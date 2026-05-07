From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 1.22.6 -> 1.22.7
Date: Thu, 07 May 2026 12:47:34 +0000
Message-ID: <517649.c4397223400@nixpkgs.nixlore.dev>
In-Reply-To: <517649@nixpkgs.nixlore.dev>
References: <517649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517649#issuecomment-4397223400
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A test defined in `passthru.tests` did not pass.

Maybe the error message is just bad and the problem is really that Consul needs `NIXPKGS_ALLOW_UNFREE=1`, but @r-ryantm maybe doesn't set that for the test, but only does it for the package (because it claims the package builds)?

Because for me the tests pass with `NIXPKGS_ALLOW_UNFREE=1 NIX_PATH=nixpkgs=. nix-build --no-out-link -A consul.tests`.

Any ideas @ryantm?
