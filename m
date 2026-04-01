From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: 3.7.0 -> 3.7.1
Date: Wed, 01 Apr 2026 01:13:05 +0000
Message-ID: <505511.c4166737831@nixpkgs.nixlore.dev>
In-Reply-To: <505511@nixpkgs.nixlore.dev>
References: <505511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505511#issuecomment-4166737831
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505511 --additional-package openvswitch.passthru.tests`
Commit: `fe75bc906801d635c80dbce0ae451fc16a471979`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- openvswitch.passthru.tests.incus
- ovn
- ovn.dev
- ovn.lib
- ovn.man
- ovn.tools

  :white_check_mark: 72 packages built:

- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- fdroidserver
- fdroidserver.dist
- field-monitor
- gnome-boxes
- kraft
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- librenms
- libvirt
- libvirt-dbus
- libvirt-dbus.man
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- openvswitch
- openvswitch-dpdk
- openvswitch-dpdk.dev
- openvswitch-dpdk.lib
- openvswitch-dpdk.man
- openvswitch-dpdk.tools
- openvswitch.dev
- openvswitch.lib
- openvswitch.man
- openvswitch.passthru.tests.default
- openvswitch.tools
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- pipework
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- xen (python313Packages.xen)
- xen.boot (python313Packages.xen.boot)
- xen.dev (python313Packages.xen.dev)
- xen.doc (python313Packages.xen.doc)
- xen.man (python313Packages.xen.man)
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.libvirt
- python314Packages.libvirt.dist
- python314Packages.xen
- python314Packages.xen.boot
- python314Packages.xen.dev
- python314Packages.xen.doc
- python314Packages.xen.man
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- xen-guest-agent

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openvswitch.passthru.tests.incus

  :white_check_mark: 12 packages built:

- openvswitch
- openvswitch.dev
- openvswitch.lib
- openvswitch.man
- openvswitch.passthru.tests.default
- openvswitch.tools
- ovn
- ovn.dev
- ovn.lib
- ovn.man
- ovn.tools
- pipework

---

Error logs: `x86_64-linux`

ovn
<pre>2026-04-01T01:07:17.349Z|00002|vlog|INFO|opened log file /build/source/tests/testsuite.dir/0569/northd/ovn-northd.log
2026-04-01T01:07:17.349Z|00003|ovn_northd|INFO|OVN internal version is : [26.03.0-21.8.0-82.13]
2026-04-01T01:07:17.350Z|00004|ovn_parallel_hmap|INFO|Setting thread count to 4
2026-04-01T01:07:17.350Z|00005|ovn_parallel_hmap|INFO|Creating new pool with size 4
2026-04-01T01:07:17.351Z|00006|reconnect|INFO|unix:/build/source/tests/testsuite.dir/0569/ovn-nb/ovn-nb.sock: connecting...
2026-04-01T01:07:17.351Z|00007|reconnect|INFO|unix:/build/source/tests/testsuite.dir/0569/ovn-nb/ovn-nb.sock: connected
2026-04-01T01:07:17.351Z|00008|jsonrpc|DBG|unix:/build/source/tests/testsuite.dir/0569/ovn-nb/ovn-nb.sock: send request, method=&quot;get_schema&quot;, params=[&quot;_Server&quot;], id=2
2026-04-01T01:07:17.351Z|00009|ovn_northd|INFO|OVN NB IDL reconnected, force recompute.
2026-04-01T01:07:17.351Z|00010|reconnect|INFO|unix:/build/source/tests/testsuite.dir/0569/ovn-sb/ovn-sb.sock: connecting...
2026-04-01T01:07:17.351Z|00011|reconnect|INFO|unix:/build/source/tests/testsuite.dir/0569/ovn-sb/ovn-sb.sock: connected
2026-04-01T01:07:17.351Z|00012|jsonrpc|DBG|unix:/build/source/tests/testsuite.dir/0569/ovn-sb/ovn-sb.sock: send request, method=&quot;get_schema&quot;, params=[&quot;_Server&quot;], id=5
2026-04-01T01:07:17.351Z|00013|jsonrpc|DBG|unix:/build/source/tests/testsuite.dir/0569/ovn-sb/ovn-sb.sock: send request, method=&quot;lock&quot;, params=[&quot;ovn_northd&quot;], id=6
2026-04-01T01:07:17.351Z|00014|ovn_northd|INFO|OVN SB IDL reconnected, force recompute.
2026-04-01T01:07:17.351Z|00015|jsonrpc|DBG|unix:/build/source/tests/testsuite.dir/0569/ovn-nb/ovn-nb.sock: received reply, result={&quot;cksum&quot;:&quot;3009684573 744&quot;,&quot;name&quot;:&quot;_Server&quot;,&quot;tables&quot;:{&quot;Database&quot;:{&quot;columns&quot;:{&quot;cid&quot;:{&quot;type&quot;:{&quot;key&quot;:&quot;uuid&quot;,&quot;min&quot;:0}},&quot;connected&quot;:{&quot;type&quot;:&quot;boolean&quot;},&quot;index&quot;:{&quot;type&quot;:{&quot;key&quot;:&quot;integer&quot;,&quot;min&quot;:0}},&quot;leader&quot;:{&quot;type&quot;:&quot;boolean&quot;},&quot;model&quot;:{&quot;type&quot;:{&quot;key&quot;:{&quot;enum&quot;:[&quot;set&quot;,[&quot;clustered&quot;,&quot;relay&quot;,&quot;standalone&quot;]],&quot;type&quot;:&quot;string&quot;}}},&quot;name&quot;:{&quot;type&quot;:&quot;string&quot;},&quot;schema&quot;:{&quot;type&quot;:{&quot;key&quot;:&quot;string&quot;,&quot;min&quot;:0}},&quot;sid&quot;:{&quot;type&quot;:{&quot;key&quot;:&quot;uuid&quot;,&quot;min&quot;:0}}}}},&quot;version&quot;:&quot;1.2.0&quot;}, id=2
2026-04-01T01:07:17.351Z|00016|jsonrpc|DBG|unix:/build/source/tests/testsuite.dir/0569/ovn-nb/ovn-nb.sock: send request, method=&quot;monitor_cond&quot;, params=[&quot;_Server&quot;,[&quot;monid&quot;,&quot;_Server&quot;],{&quot;Database&quot;:[{&quot;columns&quot;:[&quot;name&quot;,&quot;model&quot;,&quot;connected&quot;,&quot;leader&quot;,&quot;schema&quot;,&quot;cid&quot;,&quot;index&quot;]}]}], id=7
2026-04-01T01:07:17.351Z|00017|jsonrpc|DBG|unix:/build/source/tests/testsuite.dir/0569/ovn-sb/ovn-sb.sock: received reply, result={&quot;cksum&quot;:&quot;3009684573 744&quot;,&quot;name&quot;:&quot;_Server&quot;,&quot;tables&quot;:{&quot;Database&quot;:{&quot;columns&quot;:{&quot;cid&quot;:{&quot;type&quot;:{&quot;key&quot;:&quot;uuid&quot;,&quot;min&quot;:0}},&quot;connected&quot;:{&quot;type&quot;:&quot;boolean&quot;},&quot;index&quot;:{&quot;type&quot;:{&quot;key&quot;:&quot;integer&quot;,&quot;min&quot;:0}},&quot;leader&quot;:{&quot;type&quot;:&quot;boolean&quot;},&quot;model&quot;:{&quot;type&quot;:{&quot;key&quot;:{&quot;enum&quot;:[&quot;set&quot;,[&quot;clustered&quot;,&quot;relay&quot;,&quot;standalone&quot;]],&quot;type&quot;:&quot;string&quot;}}},&quot;name&quot;:{&quot;type&quot;:&quot;string&quot;},&quot;schema&quot;:{&quot;type&quot;:{&quot;key&quot;:&quot;string&quot;,&quot;min&quot;:0}},&quot;sid&quot;:{&quot;type&quot;:{&quot;key&quot;:&quot;uuid&quot;,&quot;min&quot;:0}}}}},&quot;version&quot;:&quot;1.2.0&quot;}, id=5
2026-04-01T01:07:17.351Z|00018|jsonrpc|DBG|unix:/build/source/tests/testsuite.dir/0569/ovn-sb/ovn-sb.sock: send request, method=&quot;monitor_cond&quot;, params=[&quot;_Server&quot;,[&quot;monid&quot;,&quot;_Server&quot;],{&quot;Database&quot;:[{&quot;columns&quot;:[&quot;name&quot;,&quot;model&quot;,&quot;connected&quot;,&quot;leader&quot;,&quot;schema&quot;,&quot;cid&quot;,&quot;index&quot;]}]}], id=8
2026-04-01T01:07:17.351Z|00019|jsonrpc|DBG|unix:/build/source/tests/testsuite.dir/0569/ovn-sb/ovn-sb.sock: received reply, result={&quot;locked&quot;:true}, id=6
2026-04-01T01:07:17.351Z|00020|ovn_northd|INFO|ovn-northd lock acquired. This ovn-northd instance is now active.
2026-04-01T01:07:17.351Z|00021|jsonrpc|DBG|unix:/build/source/tests/testsuite.dir/0569/ovn-nb/ovn-nb.sock: received reply, result={&quot;Database&quot;:{&quot;51851d2b-80e4-4577-9fa0-ade8cd9663cb&quot;:{&quot;initial&quot;:{&quot;connected&quot;:true,&quot;leader&quot;:true,&quot;model&quot;:&quot;standalone&quot;,&quot;name&quot;:&quot;OVN_Northbound&quot;,&quot;schema&quot;:&quot;{\&quot;cksum\&quot;:\&quot;1537030958 45190\&quot;,\&quot;name\&quot;:\&quot;OVN_Northbound\&quot;,\&quot;tables\&quot;:{\&quot;ACL\&quot;:{\&quot;columns\&quot;:{\&quot;action\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:{\&quot;enum\&quot;:[\&quot;set\&quot;,[\&quot;allow\&quot;,\&quot;allow-related\&quot;,\&quot;allow-stateless\&quot;,\&quot;drop\&quot;,\&quot;pass\&quot;,\&quot;reject\&quot;]],\&quot;type\&quot;:\&quot;string\&quot;}}},\&quot;direction\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:{\&quot;enum\&quot;:[\&quot;set\&quot;,[\&quot;from-lport\&quot;,\&quot;to-lport\&quot;]],\&quot;type\&quot;:\&quot;string\&quot;}}},\&quot;external_ids\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:\&quot;string\&quot;,\&quot;max\&quot;:\&quot;unlimited\&quot;,\&quot;min\&quot;:0,\&quot;value\&quot;:\&quot;string\&quot;}},\&quot;label\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:{\&quot;maxInteger\&quot;:4294967295,\&quot;minInteger\&quot;:0,\&quot;type\&quot;:\&quot;integer\&quot;}}},\&quot;log\&quot;:{\&quot;type\&quot;:\&quot;boolean\&quot;},\&quot;match\&quot;:{\&quot;type\&quot;:\&quot;string\&quot;},\&quot;meter\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:\&quot;string\&quot;,\&quot;min\&quot;:0}},\&quot;name\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:{\&quot;maxLength\&quot;:63,\&quot;type\&quot;:\&quot;string\&quot;},\&quot;min\&quot;:0}},\&quot;network_function_group\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:{\&quot;refTable\&quot;:\&quot;Network_Function_Group\&quot;,\&quot;type\&quot;:\&quot;uuid\&quot;},\&quot;min\&quot;:0}},\&quot;options\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:\&quot;string\&quot;,\&quot;max\&quot;:\&quot;unlimited\&quot;,\&quot;min\&quot;:0,\&quot;value\&quot;:\&quot;string\&quot;}},\&quot;priority\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:{\&quot;maxInteger\&quot;:32767,\&quot;minInteger\&quot;:0,\&quot;type\&quot;:\&quot;integer\&quot;}}},\&quot;sample_est\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:{\&quot;refTable\&quot;:\&quot;Sample\&quot;,\&quot;type\&quot;:\&quot;uuid\&quot;},\&quot;min\&quot;:0}},\&quot;sample_new\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:{\&quot;refTable\&quot;:\&quot;Sample\&quot;,\&quot;type\&quot;:\&quot;uuid\&quot;},\&quot;min\&quot;:0}},\&quot;severity\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:{\&quot;enum\&quot;:[\&quot;set\&quot;,[\&quot;alert\&quot;,\&quot;debug\&quot;,\&quot;info\&quot;,\&quot;notice\&quot;,\&quot;warning\&quot;]],\&quot;type\&quot;:\&quot;string\&quot;},\&quot;min\&quot;:0}},\&quot;tier\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:{\&quot;maxInteger\&quot;:3,\&quot;minInteger\&quot;:0,\&quot;type\&quot;:\&quot;integer\&quot;}}}}},\&quot;Address_Set\&quot;:{\&quot;columns\&quot;:{\&quot;addresses\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:\&quot;string\&quot;,\&quot;max\&quot;:\&quot;unlimited\&quot;,\&quot;min\&quot;:0}},\&quot;external_ids\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:\&quot;string\&quot;,\&quot;max\&quot;:\&quot;unlimited\&quot;,\&quot;min\&quot;:0,\&quot;value\&quot;:\&quot;string\&quot;}},\&quot;name\&quot;:{\&quot;type\&quot;:\&quot;string\&quot;}},\&quot;indexes\&quot;:[[\&quot;name\&quot;]],\&quot;isRoot\&quot;:true},\&quot;BFD\&quot;:{\&quot;columns\&quot;:{\&quot;detect_mult\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:{\&quot;minInteger\&quot;:1,\&quot;type\&quot;:\&quot;integer\&quot;},\&quot;min\&quot;:0}},\&quot;dst_ip\&quot;:{\&quot;type\&quot;:\&quot;string\&quot;},\&quot;external_ids\&quot;:{\&quot;type\&quot;:{\&quot;key\&quot;:\&quot;string\&quot;,\&quot;max\&quot;:\&quot;unlimited\&quot;,\&quot;min\&quot;:0,\&quot;value\&quot;:\&quot;string</pre>
