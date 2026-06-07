From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokemini: Add pokemini libretro core for RetroArch
Date: Sun, 07 Jun 2026 12:09:21 +0000
Message-ID: <527118.rc3369313419@nixpkgs.nixlore.dev>
In-Reply-To: <527118.rc3369203242@nixpkgs.nixlore.dev>
References: <527118@nixpkgs.nixlore.dev> <527118.rc3369203242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527118#discussion_r3369313419
X-GitHub-Login: aanderse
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

this advice isn't correct - this package doesn't produce a binary to execute
