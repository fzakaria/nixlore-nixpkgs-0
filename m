From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 14:52:04 +0000
Message-ID: <481112.rc2702479868@nixpkgs.nixlore.dev>
In-Reply-To: <481112.r3675529780@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.r3675529780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2702479868
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -23,14 +25,16 @@
>    buildPackages,
>    nixosTests,
>    fuse, # only needed for grub-mount
> +  xz, # for xz compression support. Usually counterproductive, at least for coreboot payloads.

If it’s not a good idea, should we be adding it?
