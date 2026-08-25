From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Tue, 25 Aug 2026 23:45:36 +0000
Message-ID: <552774.c5418538190@nixpkgs.nixlore.dev>
In-Reply-To: <552774@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#issuecomment-5418538190
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that with this we can also get rid of an [old custom 9pfs patch in qemu](https://github.com/NixOS/nixpkgs/blob/5f75813554c92857d36270da8e132bd8abef4ca0/pkgs/by-name/qe/qemu/force-uid0-on-9p.patch) and [stop applying it](https://github.com/NixOS/nixpkgs/blob/21afb5bff18125a272b395974ce0a2a0aa563321/pkgs/by-name/qe/qemu/package.nix#L288) [1]

[1]: I only started looking at this patch today because I run into a weird case with microvm.nix and realized it's because of it. I would open a PR to fix it, but I think merging this and getting rid of it completely is the better option.
