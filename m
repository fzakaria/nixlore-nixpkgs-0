From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jdk8
Date: Sun, 31 Aug 2025 20:04:59 +0000
Message-ID: <438969.c3240378850@nixpkgs.nixlore.dev>
In-Reply-To: <438969@nixpkgs.nixlore.dev>
References: <438969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438969#issuecomment-3240378850
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce this. Both `pkgs.jdk8` and `pkgs.prismlauncher` are building correctly for me (built via `nix build github:NixOS/nixpkgs#<name>`). Hydra was also able to [successfully build](https://hydra.nixos.org/job/nixpkgs/trunk/prismlauncher.x86_64-linux) `pkgs.prismlauncher` very recently, so the build is cached as well.

Are you doing some kind of override on `pkgs.jdk8`? Do you use an overlay which may be overriding a dependency used by `pkgs.jdk8`?
