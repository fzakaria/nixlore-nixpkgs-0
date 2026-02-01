From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 18.6.4 -> 18.8.3
Date: Sun, 01 Feb 2026 16:58:26 +0000
Message-ID: <485732.rc2751597189@nixpkgs.nixlore.dev>
In-Reply-To: <485732.patch.f345bd77f785@nixpkgs.nixlore.dev>
References: <485732@nixpkgs.nixlore.dev> <485732.patch.f345bd77f785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485732#discussion_r2751597189
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
> @@ -108,6 +108,52 @@ let
> [...]
> +        ];
> +
> +        preInstall = ''
> +          export CARGO_HOME="$PWD/../.cargo/"
> +          # Unpack
> +          tar xvf $gempkg
> +          # Modify
> +          touch test

is this a typo?
