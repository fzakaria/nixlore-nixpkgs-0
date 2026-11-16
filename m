From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Mon, 16 Nov 2026 09:00:42 +0000
Message-ID: <587973.c6911973150@nixpkgs.nixlore.dev>
In-Reply-To: <587973@nixpkgs.nixlore.dev>
References: <587973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587973#issuecomment-6911973150
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto `master` (`c392d2fb6`), where the version had moved to 2.3.0 — the conflict was the two `outputHash` lines, so both hashes are recomputed for 2.3.0:

- `x86_64-linux`: `opencode-node_modules` narSize 4,198,110,944 → 2,563,778,664 B; `opencode` and `opencode-desktop` build, version check passes.
- `aarch64-darwin` (on a Mac): 4,742,424,752 → 2,067,370,128 B; `opencode` and `opencode-desktop` build (signed), version check passes.

The PR description now carries the 2.3.0 numbers and the new hashes. Thanks for the review.
