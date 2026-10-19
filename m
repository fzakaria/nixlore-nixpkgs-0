From: "hfxbse" <hfxbse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: ensure the VM Nix store supports `idmap` for nixos-containers
Date: Mon, 19 Oct 2026 18:41:23 +0000
Message-ID: <454484.c6274578202@nixpkgs.nixlore.dev>
In-Reply-To: <454484@nixpkgs.nixlore.dev>
References: <454484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454484#issuecomment-6274578202
X-GitHub-Login: hfxbse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, this definitely needs a note somewhere that CT in a VM w/ PrivateUsers implies a read-only store for the host. Maybe in the privateUsers option description?

I appended a note about the default behavior to the `writableStore` description, seems more fitting to me because it is a QEMU-VM specific topic rather than a general NixOS-container one. But let me know what you think :)
