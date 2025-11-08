From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: mark as broken haskellPackages last successful Hydra build from 2015 to 2024
Date: Sat, 08 Nov 2025 15:39:09 +0000
Message-ID: <459465.rc2506984112@nixpkgs.nixlore.dev>
In-Reply-To: <459465.patch.3316cb74c71f@nixpkgs.nixlore.dev>
References: <459465@nixpkgs.nixlore.dev> <459465.patch.3316cb74c71f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459465#discussion_r2506984112
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -341,6 +341,33 @@ self: super:
> [...]
> +    # 2025-11-07: Broken since 2017 - https://github.com/NixOS/nixpkgs/pull/459465
> +    gtk-traymanager = markBroken super.gtk-traymanager;
> +    pipes-zlib = markBroken super.pipes-zlib;
> +    pthread = markBroken super.pthread;
> +    # 2025-11-07: Broken since 2018 - https://github.com/NixOS/nixpkgs/pull/459465
> +    system-linux-proc = markBroken super.system-linux-proc;
> +    # 2025-11-07: Broken since 2021 - https://github.com/NixOS/nixpkgs/pull/459465
> +    gerrit = markBroken super.gerrit;

(This seems to merely need the test suite to be disabled since it wants `/usr/bin/security` which we can't provide (?).)
