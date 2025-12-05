From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-25.11] cargo-llvm-cov: fix checkPhase using a writable $HOME
Date: Fri, 05 Dec 2025 04:36:08 +0000
Message-ID: <468002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468002
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d90ae263a6b62eff3fd3fb300a0bd6b88d8beb4a)

Manual backport of https://github.com/NixOS/nixpkgs/pull/464928 to release-25.11

Fixes https://github.com/NixOS/nixpkgs/issues/467882

---
GitHub: https://github.com/NixOS/nixpkgs/pull/468002
base-commit: bb835c14c21853c531131dcaeddd16b9ffe2d0b3
