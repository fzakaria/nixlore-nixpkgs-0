From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [26.05] dokieli: update to 0-unstable-2026-08-10, fix license
Date: Wed, 12 Aug 2026 16:09:10 +0000
Message-ID: <551931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551931
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #551891 to `release-26.05`.

Also includes the prerequisite homepage fix from master:
https://github.com/NixOS/nixpkgs/commit/3fad2800913e33fd51513ef7f50be8c189bbaf01

Cherry-pick order (clean, no conflict resolution):
1. `3fad280` dokieli: fix homepage URL redirect
2. `194d2cb` dokieli: 0-unstable-2026-05-08 -> 0-unstable-2026-08-10
3. `6e76e11` dokieli: fix license

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551931
base-commit: e289aca0ddbe0f0ed5babeb2ae476191f3e93b42
