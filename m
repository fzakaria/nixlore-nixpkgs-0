From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pear-desktop: unpinn pnpm to stop depending on marked insecure package and bring it back to cache
Date: Sat, 27 Jun 2026 05:28:10 +0000
Message-ID: <535908.rc3485334710@nixpkgs.nixlore.dev>
In-Reply-To: <535908.patch.6b379ca683a4@nixpkgs.nixlore.dev>
References: <535908@nixpkgs.nixlore.dev> <535908.patch.6b379ca683a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535908#discussion_r3485334710
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
> -    pnpm = pnpm_10_29_2;
> +    pnpm = pnpm_10;
>      fetcherVersion = 3;

It would be nice to also update to
```suggestion
    fetcherVersion = 4;
```
