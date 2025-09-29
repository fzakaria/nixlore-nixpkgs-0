From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez: Use Nixpkgs deps, make more cross-compatible
Date: Mon, 29 Sep 2025 13:16:13 +0000
Message-ID: <444854.rc2387921491@nixpkgs.nixlore.dev>
In-Reply-To: <444854.patch.876223d2edff@nixpkgs.nixlore.dev>
References: <444854@nixpkgs.nixlore.dev> <444854.patch.876223d2edff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444854#discussion_r2387921491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chez/package.nix b/pkgs/by-name/ch/chez/package.nix
> @@ -72,18 +110,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ thoughtpolice ];
> -    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [
> +      thoughtpolice
> +      RossSmyth
> +    ];
> +    platforms = lib.platforms.all;

or set platforms to linux only here.
