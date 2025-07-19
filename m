From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pgvector: temporarily disable checkPhase
Date: Sat, 19 Jul 2025 13:33:14 +0000
Message-ID: <426048.c3092354658@nixpkgs.nixlore.dev>
In-Reply-To: <426048@nixpkgs.nixlore.dev>
References: <426048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426048#issuecomment-3092354658
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I set this in my configuration.nix directly somehow?

The easiest thing to do, quite frankly, is to simply soft-fork the nixos-unstable branch, and cherry-pick the commit of interest into it.
Then, when you want to update, simply rebase on nixos-unstable again.
It honestly is **much more** time effective than doing overlays and overrides.
