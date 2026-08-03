From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aurulent-sans: migration to installFonts
Date: Mon, 03 Aug 2026 22:45:06 +0000
Message-ID: <521735.rc3708180257@nixpkgs.nixlore.dev>
In-Reply-To: <521735.patch.46e0f09353a6@nixpkgs.nixlore.dev>
References: <521735@nixpkgs.nixlore.dev> <521735.patch.46e0f09353a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521735#discussion_r3708180257
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurulent-sans/package.nix b/pkgs/by-name/au/aurulent-sans/package.nix
> @@ -2,33 +2,28 @@
> [...]
>    fetchFromGitHub,
> +  installFonts,
>  }:
>  
> -stdenvNoCC.mkDerivation rec {
> +stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "aurulent-sans";
>    version = "0.1";

```suggestion
  version = "0.1";
  
  __structuredAttrs = true;
  strictDeps = true;
```
