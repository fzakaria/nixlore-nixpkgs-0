From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: mark as broken haskellPackages last successful Hydra build from 2015 to 2024
Date: Sun, 16 Nov 2025 11:20:43 +0000
Message-ID: <459465.rc2531833829@nixpkgs.nixlore.dev>
In-Reply-To: <459465.rc2506985396@nixpkgs.nixlore.dev>
References: <459465@nixpkgs.nixlore.dev> <459465.rc2506985396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459465#discussion_r2531833829
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -341,6 +341,33 @@ self: super:
> [...]
> +    pipes-zlib = markBroken super.pipes-zlib;
> +    pthread = markBroken super.pthread;
> +    # 2025-11-07: Broken since 2018 - https://github.com/NixOS/nixpkgs/pull/459465
> +    system-linux-proc = markBroken super.system-linux-proc;
> +    # 2025-11-07: Broken since 2021 - https://github.com/NixOS/nixpkgs/pull/459465
> +    gerrit = markBroken super.gerrit;
> +    # 2025-11-07: Broken since 2023 - https://github.com/NixOS/nixpkgs/pull/459465
> +    copilot-c99 = markBroken super.copilot-c99;

Same as the other comment.
