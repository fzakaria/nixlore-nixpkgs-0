From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 27 Sep 2025 15:38:58 +0000
Message-ID: <438559.rc2384217958@nixpkgs.nixlore.dev>
In-Reply-To: <438559.rc2384210109@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.rc2384210109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2384217958
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -87,6 +87,32 @@ let
>            "pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml"
>          ];
>  
> +        programs.nixf-diagnose.enable = true;
> +        settings.formatter.nixf-diagnose = {
> +          # Make sure nixfmt cleans up behind nixf-diagnose.

(thank you)
