From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Sat, 04 Oct 2025 10:10:19 +0000
Message-ID: <448444.rc2403892057@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2403887556@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2403887556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2403892057
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -198,6 +198,16 @@ let
>                LUAROCKS_EXTRA_ARGS=" --verbose"

Edit: did this, can move it back later if desired.
