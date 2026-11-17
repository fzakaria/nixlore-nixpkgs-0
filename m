From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_latest: 26 -> 27
Date: Tue, 17 Nov 2026 00:16:29 +0000
Message-ID: <589251.patch.4bbbc0762151@nixpkgs.nixlore.dev>
In-Reply-To: <589251@nixpkgs.nixlore.dev>
References: <589251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589251/commits/4bbbc07621518901e575c8fe9b0b585d57807bf6
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 2 ++
 pkgs/top-level/all-packages.nix      | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b4c762616e38..c3e571d8435d 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -3,6 +3,8 @@
 ## Highlights {#sec-nixpkgs-release-27.05-highlights}
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- Node.js latest version has been updated from 26 to 27.
+  This introduces some breaking changes; refer to the [Node.js 27 changelog](https://github.com/nodejs/node/blob/main/doc/changelogs/CHANGELOG_V27.md) for details.
 - Node.js default version has been updated from 24 LTS to 26 LTS.
   This introduces some breaking changes; refer to the [Node.js 26 changelog](https://github.com/nodejs/node/blob/main/doc/changelogs/CHANGELOG_V26.md) for details.
   Node.js 26 no longer ships Corepack, so `nodejs` no longer provides a `corepack` executable; use the standalone `corepack` package instead.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a58fce0e449..11daaeb86e0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2187,8 +2187,8 @@ with pkgs;
   nodejs_27 = callPackage ../development/web/nodejs/symlink.nix { nodejs-slim = nodejs-slim_27; };
 
   # Update this when adding the newest nodejs major version!
-  nodejs_latest = nodejs_26;
-  nodejs-slim_latest = nodejs-slim_26;
+  nodejs_latest = nodejs_27;
+  nodejs-slim_latest = nodejs-slim_27;
 
   buildNpmPackage = callPackage ../build-support/node/build-npm-package { };
 
