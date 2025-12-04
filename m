From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] element-desktop: 1.12.3 -> 1.12.4
Date: Thu, 04 Dec 2025 15:34:04 +0000
Message-ID: <467855.patch.568981558fd3@nixpkgs.nixlore.dev>
In-Reply-To: <467855@nixpkgs.nixlore.dev>
References: <467855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467855/commits/568981558fd38ae6b7d2bfbf042f092ce4f9a225
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/element-hq/element-desktop/releases/tag/v1.12.4
Changelog: https://github.com/element-hq/element-desktop/compare/v1.12.3...v1.12.4

(cherry picked from commit 58586fea04e5231c932648343b619bc254126acb)
---
 pkgs/by-name/el/element-desktop/element-desktop-pin.nix | 6 +++---
 pkgs/by-name/el/element-desktop/yarn.nix                | 1 +
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
index a5034a0f1ae1..39f5b44f814c 100644
--- a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
+++ b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.12.3";
+  "version" = "1.12.4";
   "hashes" = {
-    "desktopSrcHash" = "sha256-4pv6KxcTocguJo7DlBO+/pi+n8JbTHWukMtagaGaDy8=";
-    "desktopYarnHash" = "sha256-lQn5dAiC15O/2eaWfWJedFjBgmnglAlmAEOhz+in0DM=";
+    "desktopSrcHash" = "sha256-6fgbwLccILdb1iCcLrKauBzWMjMAZQgKo09gZhJB9Gk=";
+    "desktopYarnHash" = "sha256-7eYmz298m6ceREcaAo9CSMMFC3fB/ZC1+ArPb9pqc0o=";
   };
 }
diff --git a/pkgs/by-name/el/element-desktop/yarn.nix b/pkgs/by-name/el/element-desktop/yarn.nix
index 159a1db2aaea..df839ddbc981 100644
--- a/pkgs/by-name/el/element-desktop/yarn.nix
+++ b/pkgs/by-name/el/element-desktop/yarn.nix
@@ -41,4 +41,5 @@ stdenvNoCC.mkDerivation {
 
   outputHash = hash;
   outputHashMode = "recursive";
+  outputHashAlgo = "sha256";
 }
