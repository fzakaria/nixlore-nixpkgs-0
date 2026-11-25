From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cadical: 3.0.1 -> 3.1.0 and fix darwin build
Date: Wed, 25 Nov 2026 19:17:11 +0000
Message-ID: <590499.rc4699715681@nixpkgs.nixlore.dev>
In-Reply-To: <590499.rc4687961992@nixpkgs.nixlore.dev>
References: <590499@nixpkgs.nixlore.dev> <590499.rc4687961992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590499#discussion_r4699715681
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cadical/package.nix b/pkgs/by-name/ca/cadical/package.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
>      rev = "rel-${finalAttrs.version}";
>      hash =
>        {
> +        "3.1.0" = "sha256-yXS0sLkTDOlaOAovoot3omE8ylHk8mYD3y5CptXbCQc=";

I just double check, and `2.0.0` was the only one I could drop. The other ones are either already used by some other packages, or will soon be used, in the case of `3.0.1` [for `lean4`](https://github.com/NixOS/nixpkgs/pull/590499#discussion_r4631650640).
