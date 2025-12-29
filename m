From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vaultwarden: 1.34.3 -> 1.35.0; vaultwarden.webvault: 2025.7.0.0 -> 2025.12.0
Date: Mon, 29 Dec 2025 11:09:26 +0000
Message-ID: <474836.rc2650737576@nixpkgs.nixlore.dev>
In-Reply-To: <474836.rc2650497343@nixpkgs.nixlore.dev>
References: <474836@nixpkgs.nixlore.dev> <474836.rc2650497343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474836#discussion_r2650737576
X-GitHub-Login: eyJhb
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

It works and compiles just fine, by doing this. This is generally what is done in other packages that has this issue :)

EDIT: not that I'm against doing something else. It's just the consensus that I saw :)
