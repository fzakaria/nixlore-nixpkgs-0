From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-nixos-26.05] bind: respect NIX_BUILD_CORES in checkPhase
Date: Fri, 13 Nov 2026 13:44:55 +0000
Message-ID: <587676.c6854720979@nixpkgs.nixlore.dev>
In-Reply-To: <587676@nixpkgs.nixlore.dev>
References: <587676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587676#issuecomment-6854720979
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587676`
Commit: `30d2c4a72fbc2edfb421f2037afd25a8ce0757ea`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.simple-container

  :white_check_mark: 1 test built:

- nixosTests.simple-vm

  :white_check_mark: 58 packages built:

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
