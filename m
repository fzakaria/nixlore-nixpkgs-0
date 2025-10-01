From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesnoth: move to pkgs/by-name, add maintainer
Date: Wed, 01 Oct 2025 21:59:09 +0000
Message-ID: <447802.rc2396008881@nixpkgs.nixlore.dev>
In-Reply-To: <447802.rc2395988446@nixpkgs.nixlore.dev>
References: <447802@nixpkgs.nixlore.dev> <447802.rc2395988446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447802#discussion_r2396008881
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

I removed it now since I'm not sure when I will have the time to package it. Thank you!
