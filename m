From: "mmulqueen" <mmulqueen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cloud Image with EFI Support
Date: Wed, 25 Nov 2026 17:16:47 +0000
Message-ID: <593170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593170
X-GitHub-Login: mmulqueen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already a cloud image that gets built on hydra. It's proxmoxCloudImage, but despite the name it's a generic cloud image. It builds only with BIOS boot support, so cannot be booted by hypervisors that only support EFI boot. There is already support for hybrid (BIOS + EFI) in [proxmox-image.nix](https://github.com/illustris/nixpkgs/blob/master/nixos/modules/virtualisation/proxmox-image.nix), but the image defaults to BIOS. I'd like to submit a PR to either build a separate EFI image or to convert the existing one from BIOS to hybrid depending on what other people think.

There is a separate image for incus that EFI boots, but it doesn't come with cloud-init.

@illustris - you've made other similar changes, any thoughts about this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/593170
