From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace: adopt and update license
Date: Wed, 09 Dec 2026 21:04:52 +0000
Message-ID: <600007.rc4863616756@nixpkgs.nixlore.dev>
In-Reply-To: <600007.patch.e9cb89f6c0d4@nixpkgs.nixlore.dev>
References: <600007@nixpkgs.nixlore.dev> <600007.patch.e9cb89f6c0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600007#discussion_r4863616756
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/replace/package.nix b/pkgs/by-name/re/replace/package.nix
> @@ -13,31 +14,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      platforms = lib.platforms.unix;
> -    license = lib.licenses.unfree;
> +    # From HPUX.Install in the source package:
> +    #
> +    #     This software is freely modifiable and re-distributable, providing
> +    #     the original unmodified text of the README is supplied with any
> +    #     re-distribution.
> +    license = lib.licenses.free;

Could you use `lib.licenses.mkLicense` here?
