From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc.910.ghc-lib{,-parser,-parser-ex}: 9.10.2.20250515 -> 9.12.2.20250421
Date: Sun, 10 Aug 2025 13:13:03 +0000
Message-ID: <432505.c3172623050@nixpkgs.nixlore.dev>
In-Reply-To: <432505@nixpkgs.nixlore.dev>
References: <432505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432505#issuecomment-3172623050
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, we should remove the corresponding `extra-packages` entries in `configuration-hackage2nix/main.yaml` and regenerate the package set since there are no other references to the packages AFAIK.
