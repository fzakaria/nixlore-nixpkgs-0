From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stack: requires Cabal < 3.12
Date: Mon, 15 Sep 2025 12:02:38 +0000
Message-ID: <443130.rc2348777329@nixpkgs.nixlore.dev>
In-Reply-To: <443130.patch.fbb0e10e5289@nixpkgs.nixlore.dev>
References: <443130@nixpkgs.nixlore.dev> <443130.patch.fbb0e10e5289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443130#discussion_r2348777329
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2198,6 +2198,70 @@ with haskellLib;
> [...]
> +              hash = "sha256-MVwYIvFwiuBx9r6QUR0dHejmsQxVI6KFoZlujSXYJPM=";
> +              includes = [
> +                "src/Stack/Prelude.hs"
> +                "src/Stack/Types/CompilerBuild.hs"
> +              ];
> +            }
> +          ))
> +        ];

Would pulling stacks source from GitHub make this simpler?

This is the diff between 3.7.1 and the commit *before* the patch you're currently using, so the additional stuff that would come with it. Most of that is docs and CI stuff, but at the very bottom there are some other changes, too.

https://github.com/commercialhaskell/stack/compare/v3.7.1...502aa27036718038f0ab64bd65f1b0f3b72d98cb
