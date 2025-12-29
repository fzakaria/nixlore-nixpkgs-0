From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: 1.34.3 -> 1.35.0; vaultwarden.webvault: 2025.7.0.0 -> 2025.12.0
Date: Mon, 29 Dec 2025 08:59:50 +0000
Message-ID: <474836.rc2650497343@nixpkgs.nixlore.dev>
In-Reply-To: <474836.patch.80284cfef03f@nixpkgs.nixlore.dev>
References: <474836@nixpkgs.nixlore.dev> <474836.patch.80284cfef03f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474836#discussion_r2650497343
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
> @@ -31,6 +31,11 @@ buildNpmPackage rec {
>      npm_config_build_from_source = "true";
>    };
>  
> +  preBuild = ''
> +    # using sass-embedded fails at executing node_modules/sass-embedded-linux-x64/dart-sass/src/dart

Can we compile that manually? Maybe bitwarden-desktop already solved this problem.
