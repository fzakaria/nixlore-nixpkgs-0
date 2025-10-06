From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Mon, 06 Oct 2025 07:32:28 +0000
Message-ID: <448444.rc2405185539@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2403875949@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2403875949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2405185539
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -209,21 +219,6 @@ let
>  
>          installPhase = ''

Are you testing this with your `tomllua` package?
The default `installPhase` calls `make install`. We should wait for https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2403881606 to be resolved before continuing here.
