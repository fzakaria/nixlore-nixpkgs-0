From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycapnp: fix failing tests
Date: Sun, 19 Apr 2026 12:44:22 +0000
Message-ID: <482314.c4275925453@nixpkgs.nixlore.dev>
In-Reply-To: <482314@nixpkgs.nixlore.dev>
References: <482314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482314#issuecomment-4275925453
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the update was done in https://github.com/NixOS/nixpkgs/commit/684d986a31000abd63afe67f76ab1a71bfcd8bf3, but the tests are still failing.

Tests could also be fixed by fetching https://github.com/capnproto/pycapnp/commit/aa90ab6844df4718f02e2ca4974858d5ab0b079c.
