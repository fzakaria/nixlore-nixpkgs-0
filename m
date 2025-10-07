From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Tue, 07 Oct 2025 18:28:46 +0000
Message-ID: <448444.rc2411536636@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2403875949@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2403875949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2411536636
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -209,21 +219,6 @@ let
>  
>          installPhase = ''

I think this is resolved now that I am using it to actually do stuff.
