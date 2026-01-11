From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-cstruct: 6.1 -> 6.2
Date: Sun, 11 Jan 2026 18:29:55 +0000
Message-ID: <478770.c3735321474@nixpkgs.nixlore.dev>
In-Reply-To: <478770@nixpkgs.nixlore.dev>
References: <478770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478770#issuecomment-3735321474
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `nix build -L .#legacyPackages.aarch64-linux.unblob --rebuild` results in `FAILED tests/test_handlers.py` tests on my `x86_64-linux` machine.
- `nix build .#unblob --rebuild` works fine on the same `x86_64-linux` machine.
- `nix build -L .#unblob --rebuild` wrorks fine on a `aarch64-linux` hetzner cloud instance.

This happens with *and* without applying this PR's patch. So I assume the issue is unrelated to this PR.

CC: @vlaci (maybe this is interesting to you)
