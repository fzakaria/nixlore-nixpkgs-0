From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-hub: 2.12.2 -> 2.22.0
Date: Wed, 30 Sep 2026 12:15:52 +0000
Message-ID: <568616.patch.300bc506ff64@nixpkgs.nixlore.dev>
In-Reply-To: <568616@nixpkgs.nixlore.dev>
References: <568616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568616/commits/300bc506ff64c248614b1143171b0c904856aa29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-hub/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
index 83f6f7d263de..e3c731471f56 100644
--- a/pkgs/by-name/an/antigravity-hub/package.nix
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -45,21 +45,21 @@ let
   sources = {
     x86_64-linux = {
       platform = "linux-x64";
-      hash = "sha256-/C4q9JpFrv7pVYvOVqqku94A1WDTVDV68bg0qd1DzTM=";
+      hash = "sha256-7AlHPjsSvkNTjBn5mSlg16JUnN7NMcjDXGmvd/46pPE=";
     };
     aarch64-linux = {
       platform = "linux-arm";
-      hash = "sha256-cgSbIH0cF5qFJKTc8TxPhtjLulmdhF/cRX3g9/ES6Rg=";
+      hash = "sha256-dG+uECtVK2wBhlFqm9ioRfOXuCsniJ8390jOaYz9CmA=";
     };
     aarch64-darwin = {
       platform = "darwin-arm";
-      hash = "sha256-0XWhNL4ssGNB2jJs4OqLgu3PaDaRBwP5hRKAMa1kP5w=";
+      hash = "sha256-B5ugXrl2jxNGH7OUEdx7brsqwWq8kFggJzOUzob2E0A=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "antigravity-hub";
-  version = "2.12.2";
+  version = "2.22.0";
 
   src =
     let
@@ -183,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     # Download URLs embed a build ID next to the version, e.g. `2.12.2-6298742303883264`.
-    buildId = "6298742303883264";
+    buildId = "5446056071266304";
     updateScript = ./update.sh;
   };
 
