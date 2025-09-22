From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Mon, 22 Sep 2025 06:05:24 +0000
Message-ID: <444225.c3317073848@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3317073848
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @onnimonni could you please rebase this PR after #444684 / [fc1370d](https://github.com/NixOS/nixpkgs/commit/fc1370d0e1d2bfeb886c818dc23d825cad2e6917) so we can rerun nixpkgs-review?

Hey!

I think I did it but I remember sometimes it was necessary to rebase on `nixos-unstable` instead of `master`.

I ran this now:
```sh
$ git remote -v
origin	https://github.com/onnimonni/nixpkgs.git (fetch)
origin	git@github.com:onnimonni/nixpkgs.git (push)
upstream	https://github.com/NixOS/nixpkgs.git (fetch)
upstream	git@github.com:NixOS/nixpkgs.git (push)
$ git pull upstream master --rebase
$ git push origin HEAD --force-with-lease
```
