From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF (AAVMF): broken on nixos-unstable?
Date: Sat, 02 May 2026 19:19:28 +0000
Message-ID: <485220.c4364543363@nixpkgs.nixlore.dev>
In-Reply-To: <485220@nixpkgs.nixlore.dev>
References: <485220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485220#issuecomment-4364543363
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually now have a VM booted, with Secure Boot enabled, using OVMF with `QEMU_PV_VARS=true` and a JSON vars created with `virt-firmware-rs`.

This basically is a path towards removing the msVarTemplate stuff entirely, and/or replaced with the simpler `virt-firmware-rs/virt-fw-vars-setup` utility.

Hopefully I'll update https://github.com/NixOS/nixpkgs/pull/489505 soon, now that this boot issue has been somewhat cleared up.
