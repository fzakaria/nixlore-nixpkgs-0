From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokemini: Add pokemini libretro core for RetroArch
Date: Sun, 07 Jun 2026 11:03:55 +0000
Message-ID: <527118.rc3369203242@nixpkgs.nixlore.dev>
In-Reply-To: <527118.patch.b0e90aeb6613@nixpkgs.nixlore.dev>
References: <527118@nixpkgs.nixlore.dev> <527118.patch.b0e90aeb6613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527118#discussion_r3369203242
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/pokemini.nix b/pkgs/applications/emulators/libretro/cores/pokemini.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "PokeMini";
> +    rev = "bb009b1379ad15f1514f20ca7cbf710b4af42b3e";
> +    hash = "sha256-iXHUk0gWciJCKfbfIa2pOBPIOeKg1yRahNKesLRC8v8=";
> +  };
> +
> +  makefile = "Makefile";
> +
> +  meta = {

~~2 things:~~
- ~~consider adding yourself to `meta.maintainers`~~
- ~~add a `meta.mainProgram` field so things like `lib.getExe` work correctly~~

(EDIT: I'm not sure if this is actually necessary, is this pokemini core something an end user is expected to run? other `mkLibretroCore` packages don't have `meta.mainProgram` either, nor do they have `meta.maintainers` :sweat_smile: )

lgtm besides that :)
