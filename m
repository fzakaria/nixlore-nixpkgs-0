From: "ar-at-localhost" <ar-at-localhost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.yalms: init at 0.0.2
Date: Thu, 23 Apr 2026 04:06:13 +0000
Message-ID: <512253.rc3128282316@nixpkgs.nixlore.dev>
In-Reply-To: <512253.rc3126190414@nixpkgs.nixlore.dev>
References: <512253@nixpkgs.nixlore.dev> <512253.rc3126190414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512253#discussion_r3128282316
X-GitHub-Login: ar-at-localhost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -6304,6 +6304,38 @@ final: prev: {
> [...]
> +
> +      disabled = luaOlder "5.1";
> +
> +      meta = {
> +        homepage = "https://github.com/ar-at-localhost/yalms";
> +        license.fullName = "GPL-3.0";
> +        description = "Yet Another Lua Module Set - generic Lua utilities for Neovim and LuaRocks.";
> +        longDescription = "Yet Another Lua Module Set - generic Lua utilities for Neovim and LuaRocks.";

It was generated from rockspec as correctly pointed by @mrcjkb . Updated it in v0.0.2 anyway.
