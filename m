From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hatchling: 1.31.0 -> 1.32.0
Date: Sat, 22 Aug 2026 11:06:01 +0000
Message-ID: <554653.c5379894970@nixpkgs.nixlore.dev>
In-Reply-To: <554653@nixpkgs.nixlore.dev>
References: <554653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554653#issuecomment-5379894970
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the test failures are either pre-existing failures or new tests that fail because the underlying package already failed (e.g. `python315Packages.poetry-core` already failed to build, so it's expected that `python315Packages.poetry-core.passthru.tests.withChecks` fails to build).
