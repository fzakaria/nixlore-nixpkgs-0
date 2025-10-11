From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Sat, 11 Oct 2025 21:21:01 +0000
Message-ID: <444217.rc2423136572@nixpkgs.nixlore.dev>
In-Reply-To: <444217.rc2423133700@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.rc2423133700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2423136572
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,216 @@
> [...]
> +      "--skip"
> +      "graph_tests::examples::t_8c9209237ba04e67a715382c7bcbf5e0"
> +      "--skip"
> +      "graph_tests::examples::t_d2a0e9e88c41406a80a266d78f6dc7a5"
> +    ];
> +
> +    meta = meta // {
> +      broken = stdenv.hostPlatform.isMsvc; # https://github.com/unageek/inari

> When using the Cargo feature `gmp` (see below), target platforms are limited to those that are supported by the [`gmp-mpfr-sys`](https://crates.io/crates/gmp-mpfr-sys) crate. For example, MSVC is not supported.
