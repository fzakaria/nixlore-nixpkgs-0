From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openapi-generator-cli: 7.16.0 -> 7.17.0; add passthru.updateScript
Date: Tue, 04 Nov 2025 14:57:52 +0000
Message-ID: <457682.rc2490847886@nixpkgs.nixlore.dev>
In-Reply-To: <457682.rc2490781958@nixpkgs.nixlore.dev>
References: <457682@nixpkgs.nixlore.dev> <457682.rc2490781958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457682#discussion_r2490847886
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
> @@ -20,7 +20,7 @@ let
>        owner = "OpenAPITools";
>        repo = "openapi-generator";
>        tag = "v${version}";
> -      hash = "sha256-CoztWf2H2rXcx4d8Av8cBXzMqIZsrSCgx21i3+o2ufo=";
> +      hash = "sha256-9jO+u08wrxW0RcXTGDh8mpPp9Eu2PwRifKNsso6s3QM=";
>      };
>  
>      mvnHash = "sha256-5Kzv9h3X5s/1D0Gd1XQRvNGVAyf44QcriJFvS07wdZo=";

I think just running update script would do it for the author. E.g. see here the bot bumped mvnHash: https://github.com/NixOS/nixpkgs/pull/446907/files
