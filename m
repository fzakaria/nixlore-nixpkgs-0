From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: add sdl3 dependencies
Date: Thu, 07 Aug 2025 08:49:29 +0000
Message-ID: <431471.c3163155352@nixpkgs.nixlore.dev>
In-Reply-To: <431471@nixpkgs.nixlore.dev>
References: <431471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431471#issuecomment-3163155352
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are we passing both SDL2 and SDL3? I don't see a variant defined in `pkgs/top-level/all-packages.nix`.

`SDL2` is now `SDL2_compat` so we are in effect already using `SDL3` but it obviously makes more sense to use the proper `SDL3` if supported.
