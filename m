From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [25.05] ci/pinned: update
Date: Thu, 24 Jul 2025 13:00:02 +0000
Message-ID: <428039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428039
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #427437

cherry-picked most commits, except the two `treewide: run nixfmt ...`, which I recreated.

Had to resolve conflicts in the "fix syntax errors in code blocks" commit. `treefmt` with `markdown-code-runner` ran successfully afterwards, so I was still successful in fixing these.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/428039
base-commit: 8c140a326a2eb9fa7bd4269456529d0be6173798
