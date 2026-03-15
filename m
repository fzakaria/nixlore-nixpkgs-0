From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{opentracing-*, opentracing, lightstep-haskell}: drop
Date: Sun, 15 Mar 2026 12:15:14 +0000
Message-ID: <499983.c4062875477@nixpkgs.nixlore.dev>
In-Reply-To: <499983@nixpkgs.nixlore.dev>
References: <499983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499983#issuecomment-4062875477
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that it is currently not possible to outright remove packages from the haskell package set pending https://github.com/NixOS/cabal2nix/pull/667. Adding the packages in question to `dont-distribute` is the best solution at the moment. Just run `./maintainers/script/haskell/regenerate-hackage-packages.sh --fast` on your branch to get the generated output into a state others will be able to reproduce later.
