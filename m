From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.4.0 -> 2.4.1
Date: Thu, 02 Jul 2026 23:06:59 +0000
Message-ID: <537713.rc3516543265@nixpkgs.nixlore.dev>
In-Reply-To: <537713.patch.544d585a0501@nixpkgs.nixlore.dev>
References: <537713@nixpkgs.nixlore.dev> <537713.patch.544d585a0501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537713#discussion_r3516543265
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -60,13 +60,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "orca-slicer";
> -  version = "2.4.0";
> +  version = "2.4.1";

```suggestion
  version = "2.4.1";
  
  __structuredAttrs = true;
  strictDeps = true;
```
