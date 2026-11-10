From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.social-auth-core: fix build
Date: Tue, 10 Nov 2026 19:44:08 +0000
Message-ID: <586316.c6777474075@nixpkgs.nixlore.dev>
In-Reply-To: <586316@nixpkgs.nixlore.dev>
References: <586316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586316#issuecomment-6777474075
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586316 --tests`
Commit: `0381d7f27631981e737ab62d5d574e81a721e758`

---
### `aarch64-linux`

  ❌ 4 packages failed to build:

- netbox.tests.satisfiesBaseRequirements (netbox_4_7.tests.satisfiesBaseRequirements)
- weblate
- peering-manager.tests.peering-manager
- weblate.tests.weblate

  ✅ 1 test built:

- netbox.tests.netbox (netbox_4_7.tests.netbox)

  ✅ 37 packages built:

- netbox (netbox_4_7)
- netboxPlugins.netbox-attachments
- netboxPlugins.netbox-reorder-rack
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-routing
- netboxPlugins.netbox-cable-labels
- netboxPlugins.netbox-floorplan-plugin
- peering-manager
- python313Packages.djoser
- python314Packages.djoser
- python314Packages.social-auth-app-django
- python314Packages.social-auth-core
- python313Packages.social-auth-core
- netboxPlugins.netbox-peering-manager
- python313Packages.social-auth-app-django
- netboxPlugins.netbox-facts
- umap
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-fms
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-qrcode
- netboxPlugins.netbox-documents
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-topology-views
- netboxPlugins.netbox-contract
- netboxPlugins.netbox-notices
- netboxPlugins.netbox-plugin-prometheus-sd
- netboxPlugins.netbox-wdm
- netboxPlugins.netbox-security
- netboxPlugins.netbox-interface-synchronization
- netboxPlugins.netbox-bgp
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-sqids
- netboxPlugins.netbox-rir-manager
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-lifecycle

---

netbox.tests.satisfiesBaseRequirements
<pre>  - django-prometheus!=2.4.1,&lt;2.5.0,&gt;=2.4.0 not satisfied by version 2.5.0
  - django-rich not installed
  - djangorestframework==3.18.0 not satisfied by version 3.18.3
  - pymdown-extensions not installed</pre>

peering-manager.tests.peering-manager
<pre>machine # Destroying test database for alias &#x27;default&#x27;...
machine # [  135.835714] postgres[775]: [775] LOG:  checkpoint starting: immediate force wait
machine # [  135.986421] postgres[775]: [775] LOG:  checkpoint complete: wrote 1561 buffers (9.5%), wrote 4 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.040 s, sync=0.098 s, total=0.152 s; sync files=1788, longest=0.001 s, average=0.001 s; distance=27218 kB, estimate=27218 kB; lsn=0/320CFD0, redo lsn=0/320CF78
machine # [  136.931458] sudo[1202]: pam_unix(sudo:session): session closed for user peering-manager
[137.92s] machine: output: Found 1092 test(s).
System check identified no issues (0 silenced).

[138.33s] !!! Test &quot;checks succeed&quot; failed with error: &quot;command `cd /nix/store/0k1c653pwrzymrnbddz3bqa16irk9ihv-peering-manager-1.10.4/opt/peering-manager ; peering-manager-manage test --no-input` failed (exit code 1)&quot;
[138.33s] !!! Traceback (most recent call last):
[138.33s] !!!   File &quot;&lt;string&gt;&quot;, line 19, in &lt;module&gt;
[138.33s] !!!     machine.succeed(
[138.33s] !!!
[138.33s] !!! RequestedAssertionFailed: command `cd /nix/store/0k1c653pwrzymrnbddz3bqa16irk9ihv-peering-manager-1.10.4/opt/peering-manager ; peering-manager-manage test --no-input` failed (exit code 1)
[138.33s] cleanup
[138.33s] kill QemuMachine (pid 45)
machine # qemu-system-aarch64: terminating on signal 15 from pid 45 (/nix/store/9zyabiswyisqky2gd1d3z1ig5rm7dd94-python3-3.14.10/bin/python3.14)
machine # [2026-11-10T19:28:58Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-10T19:28:58Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-10T19:28:58Z INFO  virtiofsd] Client disconnected, shutting down
[138.60s] (finished: cleanup, in 0.27 seconds)</pre>
