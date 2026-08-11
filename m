From: =?utf-8?q?Marco_K=C3=B6pcke?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] jetbrains: update README
Date: Tue, 11 Aug 2026 06:53:56 +0000
Message-ID: <551369.patch.430f8ddcc613@nixpkgs.nixlore.dev>
In-Reply-To: <551369@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369/commits/430f8ddcc613948c7656e62e5a958e08f2ddde7f
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/readme.md | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index 131aac7e56b3..f8ee6726ec07 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -78,13 +78,15 @@ Any comments or other manual changes between these markers will be removed when
  - Add it to the table at the top ("IDE packages")
 
 ### TODO:
- - move PyCharm overrides to a common place outside of `default.nix`
- - package `patchSharedLibs` from `default.nix` as a hook
- - cleanup this TODO list, especially the following points, which have been here since 2023
+ - switch builder to `extendMkDerivation` and get rid of `overrideAttrs` in IDE drvs:
+   - see https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655348886
+   - see https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655305961
+ - cleanup this TODO list, especially the following points, which (mostly) have been here since 2023
  - replace `libxcrypt-legacy` with `libxcrypt` when supported
  - make `jetbrains-remote-dev.patch` cleaner
  - is extraLdPath needed for IDEA?
  - from source builds:
+   - switch to Bazel builds, see https://github.com/NixOS/nixpkgs/pull/531637
    - remove timestamps in output `.jar` of `jps-bootstrap`
    - automated update scripts
    - fetch `.jar`s from stuff built in nixpkgs when available
