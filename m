From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: NetBox plugins
Date: Mon, 25 May 2026 10:29:34 +0000
Message-ID: <523947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523947
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue tracks the status of NetBox plugins in the `netboxPlugins` package set.

| Plugin Name                                                                                  | Status                                    | PR      |
|----------------------------------------------------------------------------------------------|-------------------------------------------|---------|
| [Attachments](https://github.com/Kani999/netbox-attachments)                                 | ✅                                        |         |
| [BGP](https://github.com/netbox-community/netbox-bgp)                                        | ✅                                        |         |
| [Branching](https://github.com/netboxlabs/netbox-branching)                                  | stale, help needed                        | #382309 |
| [Cable Labels](https://github.com/jsenecal/netbox-cable-labels)                              | ✅                                        |         |
| [Ceph](https://github.com/emersonfelipesp/netbox-ceph)                                       | internal server error                     | #564841 |
| [Config Backup](https://github.com/DanSheps/netbox-config-backup)                            | ✅                                        |         |
| [Config-diff](https://github.com/miaow2/netbox-config-diff)                                  | requires ziglang, wait for #523812      | #523959 |
| [Contextmenus](https://github.com/PieterL75/netbox_contextmenus)                             | ✅                                        |         |
| [Contract](https://github.com/mlebreuil/netbox-contract)                                     | ✅                                        |         |
| [Custom Objects](https://github.com/netboxlabs/netbox-custom-objects)                        | ✅                                        |         |
| [Data Flows](https://github.com/Alef-Burzmali/netbox-data-flows)                             | ✅                                        |         |
| [Diode](https://github.com/netboxlabs/diode-netbox-plugin/)                                  | ✅                                         |  |
| [DNS](https://github.com/peteeckel/netbox-plugin-dns)                                        | ✅                                        |         |
| [Documents](https://github.com/jasonyates/netbox-documents)                                  | ✅                                        |         |
| [Facts](https://github.com/jsenecal/netbox-facts)                                            | ✅                                        |         |
| [Fiber Management System](https://github.com/jsenecal/netbox-fms)                            | ✅                                        |         |
| [Floorplan](https://github.com/netbox-community/netbox-floorplan-plugin)                     | ✅                                        |         |
| [Initializers](https://github.com/tobiasge/netbox-initializers)                              |                                           |         |
| [Interface Synchronization](https://github.com/NetTech2001/netbox-interface-synchronization) | ✅                                        |         |
| [Inventory](https://github.com/ArnesSI/netbox-inventory)                                     | ✅                                        |         |
| [IPFabric](https://gitlab.com/ip-fabric/integrations/ipfabric-netbox)                        |                                           |         |
| [Kea](https://github.com/devon-mar/netbox-kea)                                               | stale                                     | #390144 |
| [Lifecycle](https://github.com/DanSheps/netbox-lifecycle)                                    | ✅                                        |         |
| [Lists](https://github.com/devon-mar/netbox-lists)                                           | ✅                                        |         |
| [NAPALM](https://github.com/netbox-community/netbox-napalm-plugin)                           | ✅                                        |         |
| [Notices](https://github.com/jsenecal/netbox-notices)                                        | ✅                                        |         |
| [OTP](https://github.com/k1nky/netbox-otp-plugin)                                            |                                           |         |
| [Pathways](https://github.com/jsenecal/netbox-pathways)                                      | help needed, gdal library cannot be found | #564380 |
| [Peering Manager](https://github.com/jsenecal/netbox-peering-manager/)                       | ✅                                        |         |
| [Prometheus SD](https://github.com/FlxPeters/netbox-plugin-prometheus-sd)                    | ✅                                        |         |
| [Proxbox](https://github.com/emersonfelipesp/netbox-proxbox)                                 | pytestCheckHook issue                     | #374518 |
| [QR Code](https://github.com/netbox-community/netbox-qrcode)                                 | ✅                                        |         |
| [Reorder Rack](https://github.com/netbox-community/netbox-reorder-rack)                      | ✅                                        |         |
| [RIR Manager](https://github.com/jsenecal/netbox-rir-manager)                                | ✅                                        |         |
| [Routing](https://github.com/DanSheps/netbox-routing)                                        | ✅                                        |         |
| [Secrets](https://github.com/Onemind-Services-LLC/netbox-secrets)                            | ✅                                        |         |
| [Security](https://github.com/andy-shady-org/netbox-security)                                | ✅                                        |         |
| [Slurp'it](https://gitlab.com/slurpit.io/slurpit_netbox)                                     |                                           |         |
| [Squid](https://github.com/jsenecal/netbox-sqids)                                            | ✅                                        |         |
| [SSL](https://github.com/ctrl-alt-automate/netbox-ssl)                                       |                                           |         |
| [Topology-views](https://github.com/netbox-community/netbox-topology-views)                  | ✅                                        |         |
| [Validity](https://github.com/amyasnikov/validity)                                           | not mergeable                             | #523812 |
| [Wavelength Division Multiplexing](https://github.com/jsenecal/netbox-wdm)                   | ✅                                        |         |
| netbox-spatial-lens | | #596161 |
| netbox-vcenter-server | | #596159 |

My goal is to package not only the plugins that I need, but all plugins listed on [netboxlabs.com/plugins](https://netboxlabs.com/plugins/).

There are a few exceptions: Some of the listed plugins are integrations or plugins for cloud / enterprise environments only:

- [ndx](https://netboxlabs.com/ndx/) is not a plugin, but can be used out of the box, since the provided yaml files (formally [github.com:netbox-community/devicetype-library](https://github.com/netbox-community/devicetype-library)) can be imported into netbox right away.
- [Lightyear.ai](https://netboxlabs.com/blog/netbox-labs-and-lightyear-partner-to-ease-network-connectivity-management/) (last checked Oct 2026)
- [Change Management](https://netboxlabs.com/plugins/), requires to request for a demo (last checked Oct 2026)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523947
