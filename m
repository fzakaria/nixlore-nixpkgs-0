From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: virt-secret-init-encryption.service fails to start
Date: Fri, 06 Mar 2026 11:07:34 +0000
Message-ID: <496836.c4011090103@nixpkgs.nixlore.dev>
In-Reply-To: <496836@nixpkgs.nixlore.dev>
References: <496836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496836#issuecomment-4011090103
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! =)
```
❯ sudo nixos-rebuild --keep-going --keep-failed switch --flake .
warning: Git tree '/home/spiage/repos/spiage/nixos-config' is dirty
evaluation warning: Nixpkgs 26.05 will be the last release to support x86_64-darwin; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.05
building the system configuration...
warning: Git tree '/home/spiage/repos/spiage/nixos-config' is dirty
evaluation warning: Nixpkgs 26.05 will be the last release to support x86_64-darwin; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.05
Checking switch inhibitors... done
stopping the following units: accounts-daemon.service
NOT restarting the following changed units: libvirt-guests.service
activating the configuration...
setting up /etc...
reloading user units for spiage...
restarting sysinit-reactivation.target
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service
the following new units were started: libvirtd.service, sys-devices-virtual-net-virbr0.device, sys-devices-virtual-net-virbr1.device, sys-subsystem-net-devices-virbr0.device, sys-subsystem-net-devices-virbr1.device, sysinit-reactivation.target, systemd-tmpfiles-resetup.service
Done. The new configuration is /nix/store/gm5sbsg46c4xmps4h80dfpazfckgdiwv-nixos-system-a7-26.05.20260306.1a0fccf
```
