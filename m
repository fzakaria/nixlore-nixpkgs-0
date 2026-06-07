From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deltachat-desktop: use pnpm_10
Date: Sun, 07 Jun 2026 23:52:14 +0000
Message-ID: <529291.rc3370300691@nixpkgs.nixlore.dev>
In-Reply-To: <529291.rc3370218650@nixpkgs.nixlore.dev>
References: <529291@nixpkgs.nixlore.dev> <529291.rc3370218650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529291#discussion_r3370300691
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
> @@ -49,18 +50,20 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
> -    pnpm = pnpm_9;
> +    pnpm = pnpm_10;
>      fetcherVersion = 3;

So how are people supposed to know a new version exists? Afaik not even a warning is printed.
