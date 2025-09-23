From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: do not parse the path part from Flake as a Path
Date: Tue, 23 Sep 2025 11:23:13 +0000
Message-ID: <445188.c3323580992@nixpkgs.nixlore.dev>
In-Reply-To: <445188@nixpkgs.nixlore.dev>
References: <445188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445188#issuecomment-3323580992
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested:

```
./result/bin/nixos-rebuild-ng build --flake /etc/nixos
./result/bin/nixos-rebuild-ng build --flake /etc/nixos#blackrockshooter-nixos
./result/bin/nixos-rebuild-ng build --flake ../../../../etc/nixos#blackrockshooter-nixos
~/Projects/nixpkgs/result/bin/nixos-rebuild-ng build --flake ./etc/nixos
~/Projects/nixpkgs/result/bin/nixos-rebuild-ng build --flake github:thiagokokada/nix-configs
~/Projects/nixpkgs/result/bin/nixos-rebuild-ng repl
```

All seems to be working fine.

CC @Scrumplex for review.
