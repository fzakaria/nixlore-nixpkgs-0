From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] htslib: 1.22 -> 1.24; samtools: 1.22.1 -> 1.24; bcftools: 1.22 -> 1.24
Date: Mon, 26 Oct 2026 09:47:12 +0000
Message-ID: <578983.rc4375862474@nixpkgs.nixlore.dev>
In-Reply-To: <578983.patch.e5e76d1da166@nixpkgs.nixlore.dev>
References: <578983@nixpkgs.nixlore.dev> <578983.patch.e5e76d1da166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578983#discussion_r4375862474
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samtools/package.nix b/pkgs/by-name/sa/samtools/package.nix
> @@ -5,16 +5,17 @@
> [...]
> +  nix-update-script,
>    ncurses ? null,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "samtools";
> -  version = "1.22.1";
> +  version = "1.24";

```suggestion
  version = "1.24";
  
  __structuredAttrs = true;
  strictDeps = true;
```
