From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get julia working on aarch64-darwin (redux)
Date: Wed, 20 Aug 2025 01:08:25 +0000
Message-ID: <434986.rc2286733218@nixpkgs.nixlore.dev>
In-Reply-To: <434986.rc2286343775@nixpkgs.nixlore.dev>
References: <434986@nixpkgs.nixlore.dev> <434986.rc2286343775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434986#discussion_r2286733218
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
> @@ -197,6 +197,10 @@ let
>          ];
>        }
>        ''
> +        # On macOS, this fails without a home directory
> +        mkdir ./home
> +        export HOME="$(pwd)/home"

Done
