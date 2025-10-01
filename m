From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesnoth: move to pkgs/by-name, add maintainer
Date: Wed, 01 Oct 2025 21:53:36 +0000
Message-ID: <447802.rc2395997084@nixpkgs.nixlore.dev>
In-Reply-To: <447802.rc2395988446@nixpkgs.nixlore.dev>
References: <447802@nixpkgs.nixlore.dev> <447802.rc2395988446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447802#discussion_r2395997084
X-GitHub-Login: iedame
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

That's true, I was unsure about removing it because I do want to package the latest dev version (1.19.16) eventually, but I guess for now we can clean up `all-packages.nix`.
