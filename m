From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: mark as broken haskellPackages last successful Hydra build from 2015 to 2024
Date: Sun, 16 Nov 2025 11:20:36 +0000
Message-ID: <459465.rc2531833801@nixpkgs.nixlore.dev>
In-Reply-To: <459465.rc2506984112@nixpkgs.nixlore.dev>
References: <459465@nixpkgs.nixlore.dev> <459465.rc2506984112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459465#discussion_r2531833801
X-GitHub-Login: thiagokokada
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

In my opinion if someone wants to get this working I think they can open a subsequent PR. It seems considering that this is broken since 2021 that nobody really cares about this package in darwin, so not worth to try to fix it to be honest.
