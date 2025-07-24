From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] elixir-ls: force local installation
Date: Thu, 24 Jul 2025 16:37:20 +0000
Message-ID: <428048.c3114129296@nixpkgs.nixlore.dev>
In-Reply-To: <428048@nixpkgs.nixlore.dev>
References: <428048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428048#issuecomment-3114129296
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, this looks better
```
𑁱 nix run github:nixos/nixpkgs/backport-427805-to-release-25.05#elixir-ls
Running /nix/store/bkxqn541azyx0am1qakxbwxjik3qsid2-elixir-ls-0.28.1/scripts/launch.sh
Installing local ElixirLS from /nix/store/bkxqn541azyx0am1qakxbwxjik3qsid2-elixir-ls-0.28.1
Running in /Users/adam

<SNIP>

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Started ElixirLS v0.28.1","type":3}}Content-Length: 101
```
