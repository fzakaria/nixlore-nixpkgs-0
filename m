From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: add boot.bcachefs.package
Date: Wed, 17 Sep 2025 19:36:58 +0000
Message-ID: <442667.c3304324818@nixpkgs.nixlore.dev>
In-Reply-To: <442667@nixpkgs.nixlore.dev>
References: <442667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442667#issuecomment-3304324818
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did someone mention that you don't use DKMS?)

I'm not an expert, but I imagine the standard nixos build processes and derivations for the kernel effectively reimplement it, yeah.

**Edit:** [pkgs/os-specific/linux/system76](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/os-specific/linux/system76/default.nix) probably a nice simple example of an out-of-tree module's derivation. 

**Edit2:** and [pkgs/top-level/linux-kernels.nix](https://github.com/NixOS/nixpkgs/blob/de8b89fa237bd54ac9702987f4e3f2fc431d4046/pkgs/top-level/linux-kernels.nix#L254) has the other side of the plumbing.
