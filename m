From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z88dk: disable fortify to fix buffer overflow in z80asm
Date: Sun, 02 Aug 2026 17:08:16 +0000
Message-ID: <509123.rc3699828026@nixpkgs.nixlore.dev>
In-Reply-To: <509123.rc3699808354@nixpkgs.nixlore.dev>
References: <509123@nixpkgs.nixlore.dev> <509123.rc3699808354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509123#discussion_r3699828026
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z8/z88dk/package.nix b/pkgs/by-name/z8/z88dk/package.nix
> @@ -136,6 +136,10 @@ stdenv.mkDerivation (finalAttrs: {
>      rm src/z80asm/t/z80asm_lib.t
>    '';
>  
> +  # z88dk-z80asm triggers buffer overflow detection with FORTIFY_SOURCE=3.
> +  # Upstream bug: https://github.com/z88dk/z88dk/issues

Making one now
