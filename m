From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] uutils-coreutils: 0.0.30 -> 0.2.2; add matthiasbeyer as maintainer
Date: Sun, 14 Sep 2025 02:56:28 +0000
Message-ID: <442707.c3289128881@nixpkgs.nixlore.dev>
In-Reply-To: <442707@nixpkgs.nixlore.dev>
References: <442707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442707#issuecomment-3289128881
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gleam and haskell problems are not introduced by this PR, see https://github.com/NixOS/nixpkgs/pull/440679#issuecomment-3262840370.

The 4 elm packages are already broken on Hydra: https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/elmPackages.elmi-to-json.aarch64-darwin.
