From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-nixos-26.05] bind: 9.20.30 -> 9.20.31
Date: Wed, 18 Nov 2026 16:40:47 +0000
Message-ID: <589925.c6985016321@nixpkgs.nixlore.dev>
In-Reply-To: <589925@nixpkgs.nixlore.dev>
References: <589925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589925#issuecomment-6985016321
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589925 --additional-package nixosTests.bind`
Commit: `a39710d5eb15412d392bdd3776003b2ff564e945`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 3 tests built:

- nixosTests.bind
- nixosTests.simple-container
- nixosTests.simple-vm

  ✅ 58 packages built:

- acme-sh
- asn
- autofs5
- bash-snippets
- bind (dnsutils, host)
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
