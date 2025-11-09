From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: add support for `npm-shrinkwrap.json`
Date: Sun, 09 Nov 2025 17:03:17 +0000
Message-ID: <443832.rc2508181467@nixpkgs.nixlore.dev>
In-Reply-To: <443832.patch.3ef36b4fd0a2@nixpkgs.nixlore.dev>
References: <443832@nixpkgs.nixlore.dev> <443832.patch.3ef36b4fd0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443832#discussion_r2508181467
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
> @@ -22,20 +22,17 @@ let
> [...]
> +    hash = "sha256-V/y2gsHjcWyduIYq+lddRqAC5ECafNBXQ0tiK/dLHOI=";
>    };
>  
> -  npmDepsHash = "sha256-ZunJp1wY8iFhEvGKPJDPcnKO/eGGVT2NduK1kjjZ2k0=";
> +  npmDepsHash = "sha256-SWtWXvWUuIzMqLoEDRTqVJyWNK/FXOA/LF73kCWfuz4=";
>  
> -  postPatch = ''
> -    ln -s npm-shrinkwrap.json package-lock.json

If this PR was completely buggy, I wonder how come `balena-cli` hasn't became broken. @thunze Do you have an idea?
