From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: move the haskell specific logic into haskell
Date: Mon, 15 Dec 2025 21:09:27 +0000
Message-ID: <471148.r3580163263@nixpkgs.nixlore.dev>
In-Reply-To: <471148@nixpkgs.nixlore.dev>
References: <471148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471148#pullrequestreview-3580163263
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh no, we can't do that. This is in release.nix on purpose. release-haskell.nix is only the jobset for the haskell-updates branch - but we need the compilers to be built on master & co, that's why this stuff is in release.nix.
