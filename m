From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-parallel: 1.23.0 -> 1.24.0
Date: Sun, 16 Aug 2026 05:57:14 +0000
Message-ID: <553090.r4945540107@nixpkgs.nixlore.dev>
In-Reply-To: <553090@nixpkgs.nixlore.dev>
References: <553090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553090#pullrequestreview-4945540107
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

• Smoke tests passed for /nix/store/7jdfkm619zislgnvlvbhbi76fi6z48j0-rust-parallel-1.24.0/bin/rust-
  parallel:

  - --version reports rust-parallel 1.24.0.
  - Help output works.
  - Stdin inputs execute successfully with exit code 0.
  - Initial arguments are preserved.
  - ::: Cartesian expansion works.
  - -j 2 limits parallel jobs successfully.
  - Failed commands produce diagnostics and return exit code 1.

Reviewed-by: sedlund <sedlund@users.noreply.github.com>
