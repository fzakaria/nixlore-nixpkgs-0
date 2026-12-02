From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anthy: 9100h -> 1.0.0.20260213
Date: Wed, 02 Dec 2026 23:04:24 +0000
Message-ID: <549008.rc4777380676@nixpkgs.nixlore.dev>
In-Reply-To: <549008.patch.1765e9152a6b@nixpkgs.nixlore.dev>
References: <549008@nixpkgs.nixlore.dev> <549008.patch.1765e9152a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549008#discussion_r4777380676
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anthy/package.nix b/pkgs/by-name/an/anthy/package.nix
> @@ -1,39 +1,16 @@
> [...]
> +  fetchFromGitHub,
> +  autoconf,
> +  automake,
> +  libtool,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "anthy";

The upstream has renamed itself so let's move the package over to
```suggestion
  pname = "anthy-unicode";
```
and move the package to `anthy-unicode/package.nix`
and add an alias and make the reverse deps use the new name
