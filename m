From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: 6.4.0 -> 7.0.0
Date: Thu, 17 Jul 2025 13:22:40 +0000
Message-ID: <426038.r3029525072@nixpkgs.nixlore.dev>
In-Reply-To: <426038@nixpkgs.nixlore.dev>
References: <426038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426038#pullrequestreview-3029525072
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm a bit concerned that they're replacing a broken release, itself a security release, with a major/breaking release. Luckily I don't see us using the command that was marked breaking, and the tests pass on aarch64-linux

/nix/store/vgb0xh3zvjfgfjnalnj25x99jr89z10w-vm-test-run-forgejo-sqlite3

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
