From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Wed, 03 Jun 2026 21:09:14 +0000
Message-ID: <511524.rc3351939277@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#discussion_r3351939277
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
> @@ -6,20 +6,20 @@
> [...]
> +
>  let
>    cadical' = cadical.override { version = "2.1.3"; };
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "lean4";
> -  version = "4.30.0";
> +  version = "4.29.1";

This downgrade seems to be a result of the revert. Maybe we could keep this at 4.30.0 or is there a good reason to downgrade?
