From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rawtherapee: 5.12 -> 5.13
Date: Wed, 05 Aug 2026 17:41:42 +0000
Message-ID: <549607.rc3722752673@nixpkgs.nixlore.dev>
In-Reply-To: <549607.patch.dbf73e2776e3@nixpkgs.nixlore.dev>
References: <549607@nixpkgs.nixlore.dev> <549607.patch.dbf73e2776e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549607#discussion_r3722752673
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rawtherapee/package.nix b/pkgs/by-name/ra/rawtherapee/package.nix
> @@ -33,27 +33,21 @@
> [...]
> +  version = "5.13";
>  
>    src = fetchurl {
>      # The developers ask not to use the tarball from Github releases, see
>      # https://www.rawtherapee.com/downloads/5.12/#news-relevant-to-package-maintainers
> -    url = "https://rawtherapee.com/shared/source/rawtherapee-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-2abBBTfWSihbxGVnX+WaqpTOMiOCPfvs8K4slZkILVc=";
> +    url = "https://github.com/RawTherapee/RawTherapee/releases/download/${finalAttrs.version}/rawtherapee-${finalAttrs.version}.tar.xz";

This might seem strange given the comment above, but note that the provided `.tar.xz` is different than Githubs auto-generated `.tar.gz`. This is also currently the download link provided on the [website](https://rawtherapee.com/downloads/5.13/).
