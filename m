From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.yalms: init at 0.0.2
Date: Wed, 22 Apr 2026 10:27:01 +0000
Message-ID: <512253.rc3123260633@nixpkgs.nixlore.dev>
In-Reply-To: <512253.rc3123113669@nixpkgs.nixlore.dev>
References: <512253@nixpkgs.nixlore.dev> <512253.rc3123113669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512253#discussion_r3123260633
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
> @@ -174,4 +174,5 @@ utf8,,,,,,
>  tree-sitter-teal,,,,,,
>  vstruct,,,,,,
>  vusted,,,,,,
> +yalms,,,,,,

It's been a while since I've added a Lua package, but I usually do it manually:

- `nix run .#luarocks-nix -- nix <package>`
- Copy/paste an existing entry in `pkgs/development/lua-modules/generated-packages.nix` (making sure the new entry is in the right position, alphabetically sorted).
- Replace the content of the pasted entry with the output of `luarocks-nix`.
