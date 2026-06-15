data "azurerm_network_interface" "nicsp1 {
  for_each = var.nic_name
  name     = each.value.name
  resource_group_name = each.value.resource_group_name
  }
  output "network_interface_id" {
    value = data.azurerm_network_interface.nicsp1.id
}


