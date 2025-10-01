From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesnoth: move to pkgs/by-name, add maintainer
Date: Wed, 01 Oct 2025 21:55:26 +0000
Message-ID: <447802.rc2396000065@nixpkgs.nixlore.dev>
In-Reply-To: <447802.rc2395988446@nixpkgs.nixlore.dev>
References: <447802@nixpkgs.nixlore.dev> <447802.rc2395988446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447802#discussion_r2396000065
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13917,16 +13917,6 @@ with pkgs;
> [...]
> -    lua = lua5_4.override {
> -      postConfigure = ''
> -        makeFlagsArray+=("CC=$CXX")
> -      '';
> -    };
> -  };
> -
>    wesnoth-dev = wesnoth;

In that case leave it in for now I think and address it in the PR adding the dev version.
