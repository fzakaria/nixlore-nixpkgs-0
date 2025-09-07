From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc924Binary: drop
Date: Sun, 07 Sep 2025 19:14:58 +0000
Message-ID: <440976.rc2328809693@nixpkgs.nixlore.dev>
In-Reply-To: <440976.r3194561165@nixpkgs.nixlore.dev>
References: <440976@nixpkgs.nixlore.dev> <440976.r3194561165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440976#discussion_r2328809693
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml

As reasoned earlier, I would like to have these changes (`main.yaml`) go to `haskell-updates`.

I'm not too concerned about the other changes, but it seems like we don't need to accelerate them to master, so we might as well target `haskell-updates` with all of this.
