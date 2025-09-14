From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.20.12 -> 9.20.13
Date: Sun, 14 Sep 2025 07:07:01 +0000
Message-ID: <442556.c3289290653@nixpkgs.nixlore.dev>
In-Reply-To: <442556@nixpkgs.nixlore.dev>
References: <442556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442556#issuecomment-3289290653
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442556`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/17707077063

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nmapsi4

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 59 packages built:

- acme-sh
- asn
- autofs5
- bashSnippets
- bind
- bind.dev
- dnsutils (bind.dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- blueberry
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- dig (dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man)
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
- nemo.dev
- pihole
- pihole-web
- pix
- python312Packages.python-xapp
- python313Packages.python-xapp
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
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xreader
- xviewer

---

Error logs: `x86_64-linux`

tests.devShellTools.nixos
<pre>docker # [  919.085611] systemd[1]: Starting Cleanup of Temporary Directories...
docker # [  919.129622] dockerd[880]: time=&quot;2025-09-14T07:06:28.427751328Z&quot; level=info msg=&quot;Layer sha256:263c5a91d76cbe06ff38b36fa34afbafb8be02f8694a3d1c35a213c96abd1e94 cleaned up&quot;
docker # [  919.163374] dockerd[880]: time=&quot;2025-09-14T07:06:28.461072044Z&quot; level=info msg=&quot;Layer sha256:8dae808e589e787d98ff31a8f224aeb465ffb8461b062f9de79d930abb308b47 cleaned up&quot;
docker # [  919.197925] dockerd[880]: time=&quot;2025-09-14T07:06:28.496158347Z&quot; level=info msg=&quot;Layer sha256:2a44d47985b76bb6efb11a4b858967cefff20e246cae5b06d5b7eca11e78fe30 cleaned up&quot;
docker # [  919.209750] dockerd[880]: time=&quot;2025-09-14T07:06:28.507731605Z&quot; level=info msg=&quot;Layer sha256:2806b059b19eda00ba02bbe284c246777808c6865a8fb4811943238fb9372d30 cleaned up&quot;
docker # write /nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/libexec/gcc/x86_64-unknown-linux-gnu/14.3.0/lto1: no space left on device
docker # [  919.344987] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
docker # [  919.352239] systemd[1]: Finished Cleanup of Temporary Directories.
docker: output:
!!! Test &quot;buildNixShellImage: home directory is writable by default&quot; failed with error: &quot;command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 46, in &lt;module&gt;
!!!     docker.succeed(
!!!
!!! RequestedAssertionFailed: command `/nix/store/a103729af9av5434qr1lpb0rcajnz0rl-stream-nix-shell-writable-home | docker load` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nmapsi4

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 54 packages built:

- acme-sh
- asn
- autofs5
- bashSnippets
- bind
- bind.dev
- dnsutils (bind.dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- blueberry
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- dig (dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man)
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
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- pihole
- pihole-web
- pix
- python312Packages.python-xapp
- python313Packages.python-xapp
- sssd
- sticky
- testssl
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- twa
- warpinator
- wsl-vpnkit
- xapp
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xreader
- xviewer

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- nmapsi4

  :x: 1 package failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)

  :white_check_mark: 13 packages built:

- acme-sh
- asn
- bind
- bind.dev
- dnsutils (bind.dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- dig (dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man)
- inxi
- nagiosPlugins.check_ssl_cert
- testssl
- twa

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- nmapsi4

  :x: 2 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64

  :white_check_mark: 13 packages built:

- acme-sh
- asn
- bind
- bind.dev
- dnsutils (bind.dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- dig (dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man)
- inxi
- nagiosPlugins.check_ssl_cert
- testssl
- twa
