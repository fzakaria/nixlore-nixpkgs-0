From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Sun, 16 Aug 2026 16:32:04 +0000
Message-ID: <553326.rc3792229324@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3792229324
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -78,22 +50,28 @@ let
> [...]
> +  mps = callPackage ./ides/mps.nix { };
> +  phpstorm = callPackage ./ides/phpstorm.nix { };
> +  pycharm = callPackage ./ides/pycharm.nix { inherit pyCharmCommonOverrides; };
> +  pycharm-oss = callPackage ./ides/pycharm-oss.nix { inherit pyCharmCommonOverrides; };
> +  rider = callPackage ./ides/rider.nix { inherit patchSharedLibs; };
> +  ruby-mine = callPackage ./ides/ruby-mine.nix { };
> +  rust-rover = callPackage ./ides/rust-rover.nix { inherit patchSharedLibs; };
> +  webstorm = callPackage ./ides/webstorm.nix { };

Nice simplification!
