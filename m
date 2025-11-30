From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: remove old throwing lua and writers aliases
Date: Sun, 30 Nov 2025 14:02:20 +0000
Message-ID: <456468.c3592574560@nixpkgs.nixlore.dev>
In-Reply-To: <456468@nixpkgs.nixlore.dev>
References: <456468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456468#issuecomment-3592574560
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I miss some context I think. Ok for removing old aliases but why remove the infra, is this part of a bigger cleanup

There is an existing pattern:
```
➜ fd aliases
maintainers/scripts/remove-old-aliases.py
pkgs/applications/editors/kakoune/plugins/aliases.nix
pkgs/applications/editors/vim/plugins/aliases.nix
pkgs/build-support/writers/aliases.nix
pkgs/by-name/km/kmod-debian-aliases/
pkgs/development/cuda-modules/aliases.nix
pkgs/development/lua-modules/aliases.nix
pkgs/development/node-packages/aliases.nix
pkgs/development/python-modules/click-aliases/
pkgs/top-level/aliases.nix
pkgs/top-level/darwin-aliases.nix
pkgs/top-level/python-aliases.nix
```

What's the recommended way to alias lua packages ?
