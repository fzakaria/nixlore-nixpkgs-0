From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install-tools: handle spaces in mount paths
Date: Wed, 21 Oct 2026 11:16:09 +0000
Message-ID: <491739.c6314581626@nixpkgs.nixlore.dev>
In-Reply-To: <491739@nixpkgs.nixlore.dev>
References: <491739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491739#issuecomment-6314581626
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 7a0f122f5090cf4c2ade2a13a0e229d4e19ba71f → ae813a00c8bc450a61c453152ed70ea165c8fb8a

Expand this for a reproducible command.
```sh
npb --base 7a0f122f5090cf4c2ade2a13a0e229d4e19ba71f --head ae813a00c8bc450a61c453152ed70ea165c8fb8a --overlay 'final: prev: { nixosTests = final.lib.recurseIntoAttrs prev.nixosTests; }' -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 7 packages
- `nixosTests.installed-tests.flatpak-builder`
- `nixosTests.installed-tests.gjs`
- `nixosTests.installed-tests.ibus`
- `nixosTests.installed-tests.ostree`
- `nixosTests.qgis`
- `nixosTests.systemd-machinectl`
- `nixosTests.tracee`

🚫 → 🚫 · 2 packages
- `nixosTests.ec2-nixops`
- `nixosTests.lxd-image-server`

✅ → ✅ · 161 packages (160 unique)
- `nixos-install-tools.tests.nixos-install-help`
- `nixos-install-tools.tests.nixos-tests.bcache`
- `nixos-install-tools.tests.nixos-tests.bcachefsEncrypted`
- `nixos-install-tools.tests.nixos-tests.bcachefsMulti`
- `nixos-install-tools.tests.nixos-tests.bcachefsSimple`
- `nixos-install-tools.tests.nixos-tests.btrfsSimple`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvols`
- `nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback`
- `nixos-install-tools.tests.nixos-tests.clevisBcachefs`
- `nixos-install-tools.tests.nixos-tests.clevisLuksFallback`
- `nixos-install-tools.tests.nixos-tests.clevisLuks`
- `nixos-install-tools.tests.nixos-tests.clevisZfsFallback`
- `nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback`
- `nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset`
- `nixos-install-tools.tests.nixos-tests.clevisZfs`
- `nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile`
- `nixos-install-tools.tests.nixos-tests.fullDiskEncryption`
- `nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios`
- `nixos-install-tools.tests.nixos-tests.luksroot-format1`
- `nixos-install-tools.tests.nixos-tests.luksroot-format2`
- `nixos-install-tools.tests.nixos-tests.luksroot`
- `nixos-install-tools.tests.nixos-tests.lvm`
- `nixos-install-tools.tests.nixos-tests.separateBootFat`
- `nixos-install-tools.tests.nixos-tests.separateBootZfs`
- `nixos-install-tools.tests.nixos-tests.separateBoot`
- `nixos-install-tools.tests.nixos-tests.simpleLabels`
- `nixos-install-tools.tests.nixos-tests.simpleProvided`
- `nixos-install-tools.tests.nixos-tests.simpleSpecialised`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrub`
- `nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot`
- `nixos-install-tools.tests.nixos-tests.simple`
- `nixos-install-tools.tests.nixos-tests.switchToFlake`
- `nixos-install-tools.tests.nixos-tests.swraid`
- `nixos-install-tools.tests.nixos-tests.zfsroot`
- `nixos-install-tools`
- `nixosTests.activation-nix-channel`
- `nixosTests.activation.test-forbiddenDependencies-fail`
- `nixosTests.activation.test-forbiddenDependencies-succeed`
- `nixosTests.atticd`
- `nixosTests.binary-cache-no-compression`
- `nixosTests.binary-cache-xz`
- `nixosTests.binary-cache`
- `nixosTests.chromium`
- `nixosTests.containers-bridge`
- `nixosTests.containers-extra_veth`
- `nixosTests.containers-imperative-no-daemon`
- `nixosTests.containers-imperative`
- `nixosTests.containers-nested-nix`
- `nixosTests.containers-portforward`
- `nixosTests.containers-tmpfs`
- `nixosTests.ec2-image`
- `nixosTests.harmonia-gc`
- `nixosTests.harmonia`
- `nixosTests.hibernate-systemd-stage-1`
- `nixosTests.hibernate`
- `nixosTests.hydra`
- `nixosTests.image-contents`
- `nixosTests.initrd-network-openvpn`
- `nixosTests.initrd-network-ssh`
- `nixosTests.initrd-secrets-changing`
- `nixosTests.installed-tests.appstream-qt`
- `nixosTests.installed-tests.appstream`
- `nixosTests.installed-tests.colord`
- `nixosTests.installed-tests.fwupd`
- `nixosTests.installed-tests.gcab`
- `nixosTests.installed-tests.gdk-pixbuf`
- `nixosTests.installed-tests.geocode-glib`
- `nixosTests.installed-tests.glib-networking`
- `nixosTests.installed-tests.glib-testing`
- `nixosTests.installed-tests.graphene`
- `nixosTests.installed-tests.gsconnect`
- `nixosTests.installed-tests.json-glib`
- `nixosTests.installed-tests.libjcat`
- `nixosTests.installed-tests.libxmlb`
- `nixosTests.installed-tests.malcontent`
- `nixosTests.installed-tests.pipewire`
- `nixosTests.installed-tests.upower`
- `nixosTests.installed-tests.xdg-desktop-portal`
- `nixosTests.iscsi-root`
- `nixosTests.libvirtd`
- `nixosTests.listmonk`
- `nixosTests.lix`
- `nixosTests.lorri`
- `nixosTests.lxc`
- `nixosTests.man`
- `nixosTests.mastodon.remote-databases`
- `nixosTests.mastodon.standard`
- `nixosTests.misc`
- `nixosTests.modularService`
- `nixosTests.nar-serve`
- `nixosTests.ncps-custom-sqlite-directory`
- `nixosTests.ncps-custom-storage-local`
- `nixosTests.ncps`
- `nixosTests.nix-config`
- `nixosTests.nix-daemon-firewall`
- `nixosTests.nix-daemon-unprivileged`
- `nixosTests.nix-local-store`
- `nixosTests.nix-required-mounts`
- `nixosTests.nix-serve-ssh`
- `nixosTests.nix-serve`
- `nixosTests.nix-upgrade`
- `nixosTests.nixos-generate-config`
- `nixosTests.nixseparatedebuginfod2`
- `nixosTests.novacomd`
- `nixosTests.ntfy-sh-migration`
- `nixosTests.ntfy-sh`
- `nixosTests.ocsinventory-agent`
- `nixosTests.oddjobd`
- `nixosTests.opensearch-dashboards`
- `nixosTests.opensmtpd-rspamd`
- `nixosTests.opensmtpd`
- `nixosTests.openstack-image-metadata`
- `nixosTests.osquery`
- `nixosTests.oxidized`
- `nixosTests.patroni`
- `nixosTests.peertube`
- `nixosTests.pleroma`
- `nixosTests.podman-tls-ghostunnel`
- `nixosTests.podman`
- `nixosTests.pomerium`
- `nixosTests.postfix-raise-smtpd-tls-security-level`
- `nixosTests.postfix`
- `nixosTests.prosody-mysql`
- `nixosTests.qemu-vm-restrictnetwork`
- `nixosTests.qemu-vm-store`
- `nixosTests.qgis-ltr`
- `nixosTests.replace-dependencies`
- `nixosTests.rkvm`
- `nixosTests.routinator`
- `nixosTests.rss2email`
- `nixosTests.rsyncd`
- `nixosTests.rush`
- `nixosTests.sslh`
- `nixosTests.sssd-ldap`
- `nixosTests.sssd-legacy-config`
- `nixosTests.stash`
- `nixosTests.step-ca`
- `nixosTests.stub-ld`
- `nixosTests.swapspace`
- `nixosTests.system-services-compliance.eval`
- `nixosTests.systemd-confinement`
- `nixosTests.systemd-initrd-networkd-openvpn`
- `nixosTests.systemd-initrd-networkd-ssh`
- `nixosTests.systemd-networkd-ipv6-prefix-delegation`
- `nixosTests.szurubooru`
- `nixosTests.tigervnc`
- `nixosTests.tinc`
- `nixosTests.tpm-ek`
- `nixosTests.varnish80`
- `nixosTests.vinyl-cache_9`
- `nixosTests.vm-variant`
- `nixosTests.yb`
- `tests.nixos-functions.nixos-test`
- `tests.testers.lycheeLinkCheck.network`
- `tests.testers.nixosTest-example`
- `tests.testers.runNixOSTest-example` = `tests.testers.runNixOSTest-extendNixOS`
- `tests.trivial-builders.references`
