From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lux-lua: fix darwin build
Date: Mon, 09 Feb 2026 22:26:12 +0000
Message-ID: <488884.rc2784836086@nixpkgs.nixlore.dev>
In-Reply-To: <488884.rc2784824376@nixpkgs.nixlore.dev>
References: <488884@nixpkgs.nixlore.dev> <488884.rc2784824376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488884#discussion_r2784836086
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
> @@ -62,6 +63,8 @@ toLuaModule (
>        LIBGIT2_NO_VENDOR = 1;
>        LIBSSH2_SYS_USE_PKG_CONFIG = 1;
>        LUX_SKIP_IMPURE_TESTS = 1; # Disable impure unit tests
> +      # Allow undefined symbols on Darwin - they will be provided by Neovim's LuaJIT runtime

Sure, i can try limiting to x86 first
