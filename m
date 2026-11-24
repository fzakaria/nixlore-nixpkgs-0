From: "har7an" <har7an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Rephrase doc-comment of 'legacyPackages'
Date: Tue, 24 Nov 2026 05:44:21 +0000
Message-ID: <565820.rc4675994578@nixpkgs.nixlore.dev>
In-Reply-To: <565820.rc4652594946@nixpkgs.nixlore.dev>
References: <565820@nixpkgs.nixlore.dev> <565820.rc4652594946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565820#discussion_r4675994578
X-GitHub-Login: har7an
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

I tried to avoid negations (the `not` in your suggestion) and the rest of these docs (unless I'm mistaken) uses the phrasing "flake (output)? attribute(s)?" so I hope that's fine?
