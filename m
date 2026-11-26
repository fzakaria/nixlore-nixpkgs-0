From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Rephrase doc-comment of 'legacyPackages'
Date: Thu, 26 Nov 2026 21:27:13 +0000
Message-ID: <565820.rc4713491106@nixpkgs.nixlore.dev>
In-Reply-To: <565820.rc4652594946@nixpkgs.nixlore.dev>
References: <565820@nixpkgs.nixlore.dev> <565820.rc4652594946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565820#discussion_r4713491106
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -205,21 +205,33 @@
> [...]
> -        attribute it displays `omitted` instead of evaluating all packages,
> -        which keeps `nix flake show` on Nixpkgs reasonably fast, though less
> -        information rich.
> +        The "legacy" in `legacyPackages` means that the packages exposed
> +        through this attribute are "original" packages, rather than "old"
> +        packages. In fact, `legacyPackages` is an alternative to the `packages`
> +        output attribute of `flake.nix` files with added special handling (See
> +        <https://github.com/NixOS/nix/blob/8fd18d36f67c7b23013dc1115019103423784fba/src/nix/flake.cc#L1393-L1429>).

Oh sure, that's fine. I was just going off of what sounded more natural to me.
