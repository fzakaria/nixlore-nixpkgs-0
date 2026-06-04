From: "Joaquin Gatica" <me@joaquingatica.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gulp-cli: init at 3.1.0
Date: Thu, 04 Jun 2026 20:30:10 +0000
Message-ID: <528117.patch.c75173aedc75@nixpkgs.nixlore.dev>
In-Reply-To: <528117@nixpkgs.nixlore.dev>
References: <528117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528117/commits/c75173aedc757119681dfbe298badfe6a202e803
X-GitHub-Login: joaquingatica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `nodePackages` is now removed/deprecated from nixpkgs, publishing `gulp-cli` package allows usage of this build tool.

gulp-cli: init at 3.1.0

gulp-cli: unpin node version

gulp-cli: use `tag` instead of `rev` in src fetch

gulp-cli: fix `jq` dep missing by patching in separate derivation

gulp-cli: add passthru test for version

gulp-cli: add simple passthru test for runtime output

gulp-cli: use `versionCheckHook` instead of `testVersion`

gulp-cli: use `jq` as `nativeBuildInput` instead of interpolated
---
 pkgs/by-name/gu/gulp-cli/package-lock.json | 9922 ++++++++++++++++++++
 pkgs/by-name/gu/gulp-cli/package.nix       |   83 +
 2 files changed, 10005 insertions(+)
 create mode 100644 pkgs/by-name/gu/gulp-cli/package-lock.json
 create mode 100644 pkgs/by-name/gu/gulp-cli/package.nix

[nixlore: this patch is 375733 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/gu/gulp-cli/package-lock.json b/pkgs/by-name/gu/gulp-cli/package-lock.json
diff --git a/pkgs/by-name/gu/gulp-cli/package.nix b/pkgs/by-name/gu/gulp-cli/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c75173aedc757119681dfbe298badfe6a202e803.patch
