From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] root: make rootcint and genreflex available again
Date: Thu, 28 Aug 2025 14:26:01 +0000
Message-ID: <437927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437927
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mechanism to install these binaries as hard links to `rootcling` was quite fragile. This commit suggests to just build them as separate CMake targets instead.

This fixes the compilation of `applgrid`, `apfelgrid`, and `xfitter` reported in https://github.com/NixOS/nixpkgs/pull/424032#discussion_r2305727437


FYI @veprbl

Upstream commit to ROOT:
  * https://github.com/root-project/root/pull/19769

---
GitHub: https://github.com/NixOS/nixpkgs/pull/437927
base-commit: a8b3f3cec67b596096ccdfcc5ae67e92c7ad1f9a
