From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.potator: init at 0-unstable-2026-06-04
Date: Fri, 13 Nov 2026 04:24:56 +0000
Message-ID: <529315.rc4559636549@nixpkgs.nixlore.dev>
In-Reply-To: <529315.patch.e2694cd891d6@nixpkgs.nixlore.dev>
References: <529315@nixpkgs.nixlore.dev> <529315.patch.e2694cd891d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529315#discussion_r4559636549
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/potator.nix b/pkgs/applications/emulators/libretro/cores/potator.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-XJMwvzWfgKn594ILO5RHyGA8nxegz+qBI8DHOMSHRWw=";
> +  };
> +
> +  makefile = "Makefile";
> +  preBuild = "cd platform/libretro";
> +
> +  meta = {
> +    description = "A Watara Supervision Emulator based on Normmatt version";

```suggestion
    description = "Watara Supervision Emulator based on Normmatt version";
```
