From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] courier-prime: fix version, switch to finalAttrs, use fetchFromGitHub
Date: Tue, 28 Jul 2026 19:52:49 +0000
Message-ID: <546504.rc3668738967@nixpkgs.nixlore.dev>
In-Reply-To: <546504.patch.421077cca8b5@nixpkgs.nixlore.dev>
References: <546504@nixpkgs.nixlore.dev> <546504.patch.421077cca8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546504#discussion_r3668738967
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/courier-prime/package.nix b/pkgs/by-name/co/courier-prime/package.nix
> @@ -1,24 +1,25 @@
> [...]
> +  installFonts,
>  }:
>  
> -stdenvNoCC.mkDerivation rec {
> +stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "courier-prime";
> -  version = "unstable-2019-12-05";
> +  version = "0-unstable-2019-11-20";

```suggestion

  __structuredAttrs = true;
  strictDeps = true;
```
