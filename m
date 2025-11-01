From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Sat, 01 Nov 2025 02:45:50 +0000
Message-ID: <442943.rc2483057326@nixpkgs.nixlore.dev>
In-Reply-To: <442943.rc2482028782@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev> <442943.rc2482028782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#discussion_r2483057326
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/plugins/remove-attr.py b/pkgs/by-name/pr/prettier/plugins/remove-attr.py
> @@ -0,0 +1,73 @@
> +#!/usr/bin/env nix-shell

If I remember correctly `node2nix` blessed us with it, and doing a bit of `vimgrep /remove-attr/ pkgs/by-name/pr/prettier/plugins/*` exposes a note;

> `pkgs/by-name/pr/prettier/plugins/aliases.nix`

```nix
### Deprecated aliases - for backward compatibility
###
### !!! NOTE !!!
### Use `./remove-attr.py [attrname]` in this directory to remove your alias
### from the `nodePackages` set without regenerating the entire file.
```

...  I'm not sure if it needs to be included at this point :shrug:
