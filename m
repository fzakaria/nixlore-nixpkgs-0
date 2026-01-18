From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 00:12:01 +0000
Message-ID: <481112.c3764512652@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#issuecomment-3764512652
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some module changes too, `gfxterm_menu` is primarily gone.

For some reason efi-directory is looking for `/bin.mod`.  This means we can't build iso images just yet.

Tested with `nix-build nixos/release-combined.nix -A nixos.iso_minimal.x86_64-linux`
