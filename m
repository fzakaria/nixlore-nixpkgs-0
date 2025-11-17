From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add astm
Date: Mon, 17 Nov 2025 16:25:33 +0000
Message-ID: <462308.c3542769937@nixpkgs.nixlore.dev>
In-Reply-To: <462308@nixpkgs.nixlore.dev>
References: <462308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462308#issuecomment-3542769937
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About commit hygiene: keep this branch within 2 commits
1. new maintainer
2. new package

Minor edits aren't worth commits on initiation.

(once again, see the docs on title conventions)


And on program maturity: 1 month old, 10 commits, no side contributors, is it really mature for Nixpkgs?
> - Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately.
> - How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

Nothing stops you from packaging it locally in your config or exposing the `flake.nix` or `default.nix` in the project repo itself
