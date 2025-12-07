From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum: run composer update
Date: Sun, 07 Dec 2025 19:18:04 +0000
Message-ID: <468603.r3549516992@nixpkgs.nixlore.dev>
In-Reply-To: <468603@nixpkgs.nixlore.dev>
References: <468603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468603#pullrequestreview-3549516992
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm getting a hash mismatch issue.

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/hly1yc5mj28azadcxp4girswh3vibcyk-flarum-composer-vendor-1.8.1.drv':
┃          specified: sha256-CpH36HPr8chNLflmZRzDzjyo0hiIxjPazUYHEGNlUgI=
┃             got:    sha256-peQMR7+Jx+oXo0HdXOHzTYB9Fn0AkELm43fiV4ssLnI=

```
