From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages: remove unneeded build inputs hack
Date: Fri, 27 Feb 2026 14:23:14 +0000
Message-ID: <494598.rc2864577604@nixpkgs.nixlore.dev>
In-Reply-To: <494598.patch.6a761363067b@nixpkgs.nixlore.dev>
References: <494598@nixpkgs.nixlore.dev> <494598.patch.6a761363067b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494598#discussion_r2864577604
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -27,6 +27,10 @@
>    # These are added to nativeBuildInputs when doCheck = true.
>    nativeCheckInputs ? [ ],
>  
> +  # Native dependencies required to build the rock (e.g. rockspec

first sentence seems doesnt add much (and "rocks" are already built so it should be rockspec instead).
I would keep the 2nd part aka : 
``` rockspec's `build_dependencies` converted by `luarocks nix` ```
