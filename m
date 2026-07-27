From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport staging-nixos-26.05] bind: 9.20.23 -> 9.20.26, fix tests, enable structuredAttrs, adopt
Date: Mon, 27 Jul 2026 19:31:08 +0000
Message-ID: <546392.c5095858748@nixpkgs.nixlore.dev>
In-Reply-To: <546392@nixpkgs.nixlore.dev>
References: <546392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546392#issuecomment-5095858748
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546392 --additional-package bind.passthru.tests`
Commit: `5f404f6dd47e405513f32b5a9d56a76eba530931`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.simple-container
- nixosTests.simple-vm

  :white_check_mark: 62 packages built:

- acme-sh
- asn
- autofs5
- bash-snippets
- bind (bind.passthru.tests.withCheck, dnsutils, host)
- bind.passthru.tests.bind
- bind.passthru.tests.kubernetes-dns-multi-node
- bind.passthru.tests.kubernetes-dns-single-node
- bind.passthru.tests.prometheus-exporter
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- dig
- dwm-status
- freeipa
- gnome-nettool
- hw-probe
- hypnotix
- inxi
- lbd
- librenms
- monitoring-plugins
- nagiosPlugins.check_ssl_cert
- nagiosPlugins.check_wmi_plus
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nsdiff (perl5Packages.nsdiff, perlPackages.nsdiff)
- pihole
- pihole-web
- pix
- python313Packages.pydig
- python313Packages.python-xapp
- python313Packages.sss
- python314Packages.pydig
- python314Packages.python-xapp
- python314Packages.sss
- sssd
- sticky
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- testssl
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- twa
- warpinator
- wsl-vpnkit
- xapp
- xapp-thumbnailers
- xdg-desktop-portal-xapp
- xed-editor
- xfce4-settings
- xreader
- xviewer
