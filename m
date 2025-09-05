From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.native-bignum: exclude recurseForDerivations
Date: Fri, 05 Sep 2025 10:08:45 +0000
Message-ID: <440347.c3257809416@nixpkgs.nixlore.dev>
In-Reply-To: <440347@nixpkgs.nixlore.dev>
References: <440347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440347#issuecomment-3257809416
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported these changes not because of `release-haskell.nix`, but because of `packages-config.nix`, where I had quite a few changes lately. These PRs also involved changes to `release.nix` and/or `release-outpaths.nix` (now `ci/eval/outpaths.nix`). And since we're backporting all changes to CI, one thing lead to another. TLDR: This is just part of a wider effort in that area to avoid dealing with merge conflicts when I work on the related files.
