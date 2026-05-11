From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luarocks_bootstrap: properly configure luarocks to set LUA_LIBDIR
Date: Mon, 11 May 2026 11:32:45 +0000
Message-ID: <518885.rc3218522716@nixpkgs.nixlore.dev>
In-Reply-To: <518885.rc3217933287@nixpkgs.nixlore.dev>
References: <518885@nixpkgs.nixlore.dev> <518885.rc3217933287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518885#discussion_r3218522716
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
> @@ -58,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
>      if test -n "$lua_inc"; then
>          appendToVar configureFlags "--with-lua-include=$lua_inc"
>      fi
> +    lua_lib="${lua}/lib"
> +    if test -d "$lua_inc"; then

oh yes I must have changed it before committing on accident.....
