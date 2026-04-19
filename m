From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Sun, 19 Apr 2026 15:31:35 +0000
Message-ID: <511229.rc3107059863@nixpkgs.nixlore.dev>
In-Reply-To: <511229.rc3106695493@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.rc3106695493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3107059863
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -631,34 +632,37 @@ builtins.intersectAttrs super {
> [...]
> -          pkgs.xrandr
> -          pkgs.xdummy
> -          pkgs.xterm
> -          pkgs.dbus
> -        ];
> -      testFlags = drv.testFlags or [ ] ++ [
> -        # TODO(@rvl): figure out why this doesn't work in Nixpkgs
> -        "--skip=/python-dbusmock System services/"

Oh hmm not sure, but I tried removing it and the tests all pass.
Should we look into it more?
