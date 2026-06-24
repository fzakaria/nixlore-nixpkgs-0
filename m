From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.scikit-bio: reduce openmp threads during tests
Date: Wed, 24 Jun 2026 15:24:10 +0000
Message-ID: <534961.c4790878394@nixpkgs.nixlore.dev>
In-Reply-To: <534961@nixpkgs.nixlore.dev>
References: <534961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534961#issuecomment-4790878394
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picking the correct value is also not simple, because OMP threads are on top of NIX_BUILD_CORES. The preference would be for the number to be small, but that may not be a great experience with some package tests.
