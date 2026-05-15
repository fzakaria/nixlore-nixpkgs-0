From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-color,openmoji-black: use installFonts hook
Date: Fri, 15 May 2026 13:45:39 +0000
Message-ID: <520425.c4460272482@nixpkgs.nixlore.dev>
In-Reply-To: <520425@nixpkgs.nixlore.dev>
References: <520425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520425#issuecomment-4460272482
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built on platform:
>     x86_64-linux

openmoji-color isn't building for me

```
openmoji> Running phase: installPhase
openmoji> install: will not overwrite just-created '/nix/store/yqvy0fsizf032fhp50r3y0bb3aqdnl6l-openmoji-17.0.0/share/fonts/truetype/OpenMoji-color-colr0_svg.ttf' with './build/fonts/OpenMoji-color-colr0_svg/OpenMoji-color-colr0_svg.ttf'
openmoji> install: will not overwrite just-created '/nix/store/yqvy0fsizf032fhp50r3y0bb3aqdnl6l-openmoji-17.0.0/share/fonts/truetype/OpenMoji-color-glyf_colr_0.ttf' with './build/color/OpenMoji-color-glyf_colr_0.ttf'
```
