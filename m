From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: remove myself as maintainer from reflex-frp and obsidian packages
Date: Thu, 08 Jan 2026 18:43:16 +0000
Message-ID: <477850.c3725178876@nixpkgs.nixlore.dev>
In-Reply-To: <477850@nixpkgs.nixlore.dev>
References: <477850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477850#issuecomment-3725178876
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm then should it be present in the shebang?

No, nixfmt / treefmt are not in the shebang on purpose, because they would (potentially) not get the right configuration along, because that's only available via treefmt in nix-shell. There have been some PRs removing all these from the shebangs, with discussion about it, if you want to know more.

The expectation is, that you run these things from inside a `nix-shell` session in nixpkgs.
