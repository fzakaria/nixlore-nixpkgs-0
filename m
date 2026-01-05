From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/{shoko,shoko-webui}: fix to only use stable versions; nixos/shoko: fix linkFarm
Date: Mon, 05 Jan 2026 18:35:35 +0000
Message-ID: <476922.c3711637342@nixpkgs.nixlore.dev>
In-Reply-To: <476922@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922#issuecomment-3711637342
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, what plugin did you test with?

I tested this with [my own build of luarenamer](https://git.theless.one/nanoyaki/nanopkgs/src/branch/main/pkgs/by-name/lu/luarenamer/package.nix).

> they want you to place a whole directory inside plugins, not just aibrary file.

This solution doesn't place an arbitrary file into the plugins directory, but the directory containing the plugin's files into the plugins directory.

> First, the linkfarm derivation name should be at least shoko-plugins

Agreed. Will revise
