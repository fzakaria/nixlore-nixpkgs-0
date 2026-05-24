From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/85] unsloth: add full distribution from GitHub source
Date: Sun, 24 May 2026 16:41:17 +0000
Message-ID: <523674.patch.54a15773d6be@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/54a15773d6bed736d7a3c5e87c62dd73edee9392
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds pkgs/by-name/un/unsloth as a top-level application bundling the
library, unsloth_cli, and Studio backend + frontend (Tauri/React/Vite
app built via buildNpmPackage). Upstream ships no lockfile, so a
generated package-lock.json is committed alongside the package.

The slim python3Packages.unsloth (Apache-2.0 library only, from PyPI)
is left untouched. The previous toPythonApplication wrapper line in
all-packages.nix is removed since the by-name path supersedes it.

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/un/unsloth/package-lock.json | 16800 ++++++++++++++++++++
 pkgs/by-name/un/unsloth/package.nix       |   186 +
 pkgs/top-level/all-packages.nix           |     2 -
 3 files changed, 16986 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/un/unsloth/package-lock.json
 create mode 100644 pkgs/by-name/un/unsloth/package.nix

[nixlore: this patch is 642695 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/un/unsloth/package-lock.json b/pkgs/by-name/un/unsloth/package-lock.json
diff --git a/pkgs/by-name/un/unsloth/package.nix b/pkgs/by-name/un/unsloth/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/54a15773d6bed736d7a3c5e87c62dd73edee9392.patch
