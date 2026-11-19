From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [haskell-updates] haskellPackages: stackage Nightly 2026-09-13 -> Nightly 2026-11-14
Date: Thu, 19 Nov 2026 02:30:03 +0000
Message-ID: <588173.c6997848739@nixpkgs.nixlore.dev>
In-Reply-To: <588173@nixpkgs.nixlore.dev>
References: <588173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588173#issuecomment-6997848739
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a backported [patch](https://github.com/NixOS/nixpkgs/pull/557565) in the `haskell-updates` branch that was already applied in the updated version of `enummapset` that this PR's branch has. Due to this, building `enummapset` fails unless it's overrode to have no patches.
