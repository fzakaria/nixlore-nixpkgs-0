From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.geojson: jailbreak
Date: Sun, 21 Dec 2025 20:17:26 +0000
Message-ID: <472728.rc2638080459@nixpkgs.nixlore.dev>
In-Reply-To: <472728.patch.cf7e37e2b425@nixpkgs.nixlore.dev>
References: <472728@nixpkgs.nixlore.dev> <472728.patch.cf7e37e2b425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472728#discussion_r2638080459
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix

Instead of adding `unmarkBroken`, you'll need to run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` after removing the package from `broken.yml`.
