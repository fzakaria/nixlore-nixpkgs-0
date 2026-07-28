From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: avoid massive chain of optionalAttrs
Date: Tue, 28 Jul 2026 01:01:11 +0000
Message-ID: <542082.rc3662010086@nixpkgs.nixlore.dev>
In-Reply-To: <542082.rc3660249691@nixpkgs.nixlore.dev>
References: <542082@nixpkgs.nixlore.dev> <542082.rc3660249691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542082#discussion_r3662010086
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -1094,42 +1094,45 @@ lib.fix (
> [...]
> +        ${if args ? teams then "teams" else null} = args.teams;
> +        ${if args ? hydraPlatforms then "hydraPlatforms" else null} = args.hydraPlatforms;
> +        ${if args ? badPlatforms then "badPlatforms" else null} = args.badPlatforms;
> +        ${if args ? changelog then "changelog" else null} = args.changelog;
> +        ${if args ? mainProgram then "mainProgram" else null} = args.mainProgram;
> +      };
> +    }
> +    // {

Done.
