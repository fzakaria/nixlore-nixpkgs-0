From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.px68k: init at 0-unstable-2026-04-20
Date: Mon, 08 Jun 2026 15:30:13 +0000
Message-ID: <529325.rc3374439138@nixpkgs.nixlore.dev>
In-Reply-To: <529325.r4450972609@nixpkgs.nixlore.dev>
References: <529325@nixpkgs.nixlore.dev> <529325.r4450972609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529325#discussion_r3374439138
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/px86k.nix b/pkgs/applications/emulators/libretro/cores/px86k.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  makefile = "Makefile";
> +
> +  meta = {
> +    description = "Portable SHARP X68000 Emulator for Libretro";
> +    homepage = "https://github.com/libretro/px68k-libretro";
> +    license = lib.licenses.gpl2;

given there's both GPL-2.0-only and GPL-2.0-or-later content, should be 
```suggestion
    license = lib.licenses.gpl2Only;
```
