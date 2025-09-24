From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-i18nfield: 1.10.2 -> 1.11.0
Date: Wed, 24 Sep 2025 15:46:54 +0000
Message-ID: <440363.c3329568483@nixpkgs.nixlore.dev>
In-Reply-To: <440363@nixpkgs.nixlore.dev>
References: <440363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440363#issuecomment-3329568483
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reproduced for me consistently. I noticed the test suite was running with 32 cores. With `--cores 1`, it *seems* to build fine. Already past the failing test, but not finished, yet. So maybe disable parallelism in the test-suite?

(Or at least lower it... 1 core is *really* slow)
