From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: 25.10.2 -> 26.04.4
Date: Fri, 26 Jun 2026 18:14:38 +0000
Message-ID: <535746.rc3483304618@nixpkgs.nixlore.dev>
In-Reply-To: <535746.patch.f35bb608fbc4@nixpkgs.nixlore.dev>
References: <535746@nixpkgs.nixlore.dev> <535746.patch.f35bb608fbc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535746#discussion_r3483304618
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
> @@ -20,13 +20,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "nextflow";
> -  version = "25.10.2";
> +  version = "26.04.4";

```suggestion
  version = "26.04.4";
  
  __structuredAttrs = true;
  strictDeps = true;
```
Another nitpick that might not hurt to adjust while we're here.
