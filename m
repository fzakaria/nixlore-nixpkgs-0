From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Wed, 05 Aug 2026 01:09:18 +0000
Message-ID: <540767.rc3717245214@nixpkgs.nixlore.dev>
In-Reply-To: <540767.patch.7ba3541ff016@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev> <540767.patch.7ba3541ff016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#discussion_r3717245214
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -70,6 +75,18 @@ let
>          meta.hydraPlatforms = hydraPlatforms;
>          meta.broken = broken;
>          meta.maintainers = maintainers;
> +        meta.license =
> +          # Unknown license
> +          if spdx == null || lib.any isNull spdx then

Maybe this should be lib.all on second thought.
