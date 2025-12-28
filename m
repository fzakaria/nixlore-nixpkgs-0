From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn2nix-moretea: update dependencies for yarn2nix
Date: Sun, 28 Dec 2025 22:14:41 +0000
Message-ID: <474897.patch.1536ff59f72c@nixpkgs.nixlore.dev>
In-Reply-To: <474897@nixpkgs.nixlore.dev>
References: <474897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474897/commits/1536ff59f72cc3cc4ea3dd42a3bbad3bd2ca2e7a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a lot of major version updates here, but I've tested this on itself,
and the updated version produces identical output to 25.05's version.

I also ran eslint and the formatter in this commit due to the bumps to both of those packages.

This fixes all security issues with dependencies, including CVE-2022-25860,
CVE-2020-7707, CVE-2022-25912, and about 10 others.

(cherry picked from commit 840639e826c82150ddde94cc8f6235550ea3b39b)
---
 .../tools/yarn2nix-moretea/yarn.nix           | 3676 +++++-----------
 .../yarn2nix-moretea/yarn2nix/.gitignore      |    1 +
 .../yarn2nix-moretea/yarn2nix/bin/yarn2nix.js |    6 +-
 .../yarn2nix/eslint.config.mjs                |   24 +
 .../yarn2nix/lib/fixPkgAddMissingSha1.js      |    8 +-
 .../yarn2nix/lib/generateNix.js               |   22 +-
 .../yarn2nix/lib/mapObjIndexedReturnArray.js  |    2 +-
 .../yarn2nix-moretea/yarn2nix/package.json    |   29 +-
 .../tools/yarn2nix-moretea/yarn2nix/yarn.lock | 3875 ++++++-----------
 9 files changed, 2617 insertions(+), 5026 deletions(-)
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/.gitignore
 create mode 100644 pkgs/development/tools/yarn2nix-moretea/yarn2nix/eslint.config.mjs

[nixlore: this patch is 481288 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn.nix b/pkgs/development/tools/yarn2nix-moretea/yarn.nix
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/.gitignore b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/.gitignore
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/bin/yarn2nix.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/eslint.config.mjs b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/eslint.config.mjs
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha1.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/generateNix.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/mapObjIndexedReturnArray.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/mapObjIndexedReturnArray.js
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/package.json b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/package.json
diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/1536ff59f72cc3cc4ea3dd42a3bbad3bd2ca2e7a.patch
