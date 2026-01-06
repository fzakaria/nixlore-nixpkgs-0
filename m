From: "KneeCapStealer" <KneeCapStealer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pre-switch check 'switchInhibitors' failed
Date: Tue, 06 Jan 2026 17:50:13 +0000
Message-ID: <477504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477504
X-GitHub-Login: KneeCapStealer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am making a blank issue, as I don't think it fits under any premade category.
This was the output:
```
➜  nixos git:(main) ✗ sudo nixos-rebuild switch --flake .#desktop            
warning: Git tree '/home/chris/.config/nixos' is dirty
building the system configuration...
warning: Git tree '/home/chris/.config/nixos' is dirty
Checking switch inhibitors...
Found diff in switch inhibitors:

1,2d0
< /nix/store/9m6xh63j8mvragnhra8k7rchwxldcrry-systemd-258.2
< /nix/store/jifz89y65dqfvkb9gg8q5b2zanaa0bdd-dbus-broker-37
\ No newline at end of file

The new configuration contains changes to packages that were
listed as switch inhibitors.

If you really want to switch into this configuration directly, then
you can set NIXOS_NO_CHECK=1 to ignore these pre-switch checks.

WARNING: doing so might cause the switch to fail or your system to become unstable.

Pre-switch check 'switchInhibitors' failed
Pre-switch checks failed
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/g18c49c1j2gsryglwa2jf4zsnziak1xj-nixos-system-desktop-26.05.20260105.9f0c42f/bin/switch-to-configuration switch' returned non-zero exit status 1.
```
I havn't seen this error before so I am unsure what information to provide.
I am using nixpkgs-unstable flake.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477504
