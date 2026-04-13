From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-watcom-v2-unwrapped: 0-unstable-2025-11-15 -> 0-unstable-2026-04-11, disable strictflexarrays1 to fix build
Date: Mon, 13 Apr 2026 22:19:54 +0000
Message-ID: <509090.rc3076133636@nixpkgs.nixlore.dev>
In-Reply-To: <509090.patch.b2546c2c8f90@nixpkgs.nixlore.dev>
References: <509090@nixpkgs.nixlore.dev> <509090.patch.b2546c2c8f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509090#discussion_r3076133636
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
> @@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail '-static' ""
>    '';
>  
> +  hardeningDisable = [ "strictflexarrays1" ];

```suggestion
  # https://github.com/open-watcom/open-watcom-v2/issues/1608
  hardeningDisable = [ "strictflexarrays1" ];
```
