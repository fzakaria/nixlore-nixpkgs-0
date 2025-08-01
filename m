From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.botan-bindings: Fix broken package AND haskellPackages.botan-low: Skip failing tests
Date: Fri, 01 Aug 2025 19:21:47 +0000
Message-ID: <430146.r3080336355@nixpkgs.nixlore.dev>
In-Reply-To: <430146@nixpkgs.nixlore.dev>
References: <430146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430146#pullrequestreview-3080336355
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

You'll also want to remove `botan-bindings` from `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml` and run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast`.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
