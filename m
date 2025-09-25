From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unifdef: fix build with gcc15, cleanup
Date: Thu, 25 Sep 2025 22:08:51 +0000
Message-ID: <445998.c3336090928@nixpkgs.nixlore.dev>
In-Reply-To: <445998@nixpkgs.nixlore.dev>
References: <445998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445998#issuecomment-3336090928
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445998`
Commit: `ff9b3771b3d27596a3917e4a3d6654728707a24a`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 49 packages failed to build:

- acme-sh
- age-plugin-tpm
- cvsq
- facter
- gitolite
- gp-saml-gui
- gp-saml-gui.dist
- homepage-dashboard
- htb-toolkit
- isabelle
- isabelle-components.isabelle-linter
- mullvad
- munin
- openconnect
- openconnect.dev
- openconnect_openssl
- openconnect_openssl.dev
- openvpn
- php81Extensions.snmp
- php81Extensions.snmp.dev
- php82Extensions.snmp
- php82Extensions.snmp.dev
- php83Extensions.snmp
- php83Extensions.snmp.dev
- php84Extensions.snmp
- php84Extensions.snmp.dev
- python312Packages.django-cacheops
- python312Packages.django-cacheops.dist
- python312Packages.jaraco-abode
- python312Packages.jaraco-abode.dist
- python312Packages.jaraco-net
- python312Packages.jaraco-net.dist
- python313Packages.django-cacheops
- python313Packages.django-cacheops.dist
- python313Packages.jaraco-abode
- python313Packages.jaraco-abode.dist
- python313Packages.jaraco-net
- python313Packages.jaraco-net.dist
- swtpm
- swtpm.man
- tailscale
- tailscale.derper
- testssl
- tinystatus
- tlaps
- trayscale
- unixbench
- vpn-slice
- vpn-slice.dist

  :white_check_mark: 26 packages built:

- amazon-ssm-agent
- darwin.AvailabilityVersions
- darwin.libpcap
- darwin.network_cmds
- darwin.network_cmds.man
- iodine
- iproute2mac
- lldpd
- lldpd.dev
- lldpd.doc
- lldpd.man
- nagiosPlugins.check_interfaces
- net-snmp
- net-snmp.bin
- net-snmp.dev
- net-snmp.lib
- net-tools (unixtools.net-tools)
- prometheus-snmp-exporter
- tests.pkg-config.defaultPkgConfigPackages.netsnmp
- unifdef
- unixtools.arp
- unixtools.ifconfig
- unixtools.netstat
- unixtools.ping
- unixtools.route
- vpnc-scripts

---

Error logs: `aarch64-darwin`

tailscale
<pre>ok  	tailscale.com/log/filelogger	0.178s
ok  	tailscale.com/log/sockstatlog	0.254s
ok  	tailscale.com/logpolicy	0.255s
ok  	tailscale.com/logtail	0.248s
ok  	tailscale.com/logtail/filch	0.209s
ok  	tailscale.com/maths	0.190s
ok  	tailscale.com/metrics	0.217s
ok  	tailscale.com/net/art	4.024s
ok  	tailscale.com/net/bakedroots	0.206s
?   	tailscale.com/net/batching	[no test files]
--- FAIL: TestDetectCaptivePortalReturnsFalse (0.66s)
    endpoints.go:86: captivedetection: current DERPMap is empty, using map from dnsfallback
    captivedetection.go:106: [v2] attempting to do captive portal detection on interface en0
    captivedetection.go:150: [v2] 5 available captive portal detection endpoints; trying 5
    endpoints.go:142: [v1] unexpected status code in captive portal response: want=204, got=302
    captivedetection.go:109: DetectCaptivePortal(found=true,ifName=en0)
    captivedetection_test.go:44: DetectCaptivePortal returned true, expected false.
FAIL
FAIL	tailscale.com/net/captivedetection	1.134s
FAIL</pre>
