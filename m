From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Wed, 03 Sep 2025 12:53:42 +0000
Message-ID: <439700.c3249132175@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3249132175
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request implements limited DeviceTree loader support in GRUB when building ISO images.
`boot.loader.efi.installDeviceTree` does not work for a common nixos configuration using grub bootloader.

NixOS also has the EFI bootloader Limine module which does not have deviceTree specification yet, renaming `boot.loader.systemd-boot.installDeviceTree` to a more generalized `boot.loader.efi.installDeviceTree` seems premature.

Also, there's case for grub/limine not installing kernel/dtb to EFI partition.
