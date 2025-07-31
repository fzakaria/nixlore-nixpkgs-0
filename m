From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] promptfoo: 0.79.0 -> 0.117.4
Date: Thu, 31 Jul 2025 15:04:30 +0000
Message-ID: <429871.patch.1e04a65035e6@nixpkgs.nixlore.dev>
In-Reply-To: <429871@nixpkgs.nixlore.dev>
References: <429871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429871/commits/1e04a65035e6fd06b80766ca4fe340120dfb50bd
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/promptfoo/promptfoo/compare/0.79.0...0.117.4

Changelog: https://github.com/promptfoo/promptfoo/releases/tag/0.117.4

Needed to update package-lock.json to build.
Now require a build phase to produce `dist`.
Cleanup dangling symlinks from workspaces.
---
 pkgs/by-name/pr/promptfoo/package-lock.json | 40012 ++++++++++++++++++
 pkgs/by-name/pr/promptfoo/package.nix       |    20 +-
 2 files changed, 40028 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/pr/promptfoo/package-lock.json

[nixlore: this patch is 1488530 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/pr/promptfoo/package-lock.json b/pkgs/by-name/pr/promptfoo/package-lock.json
diff --git a/pkgs/by-name/pr/promptfoo/package.nix b/pkgs/by-name/pr/promptfoo/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1e04a65035e6fd06b80766ca4fe340120dfb50bd.patch
