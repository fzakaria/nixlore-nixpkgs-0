From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dcpomatic: 2.18.51 -> 2.18.52
Date: Thu, 26 Nov 2026 16:37:56 +0000
Message-ID: <593710.patch.4f0fccc91a6c@nixpkgs.nixlore.dev>
In-Reply-To: <593710@nixpkgs.nixlore.dev>
References: <593710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593710/commits/4f0fccc91a6c233da3a0f74b1367590fb55f7286
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86fb92431a71151c71b77690af4935fb5824746f)
---
 pkgs/by-name/dc/dcpomatic/libcxml.nix | 4 ++--
 pkgs/by-name/dc/dcpomatic/libdcp.nix  | 4 ++--
 pkgs/by-name/dc/dcpomatic/package.nix | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dc/dcpomatic/libcxml.nix b/pkgs/by-name/dc/dcpomatic/libcxml.nix
index bb09fa308807..f76bb486a772 100644
--- a/pkgs/by-name/dc/dcpomatic/libcxml.nix
+++ b/pkgs/by-name/dc/dcpomatic/libcxml.nix
@@ -14,12 +14,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcxml";
-  version = "0.17.17";
+  version = "0.17.18";
 
   src = fetchgit {
     url = "https://git.carlh.net/git/libcxml.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fd6KYSQnFw3aHCQOT6TTcGUvTxIWrJeRT5rmk2CgbrQ=";
+    hash = "sha256-x3DJYs5/MJM7N22e5jSNR/OujyjVdOpQbXAnQlVIb9w=";
   };
 
   # for some reason the version is not set properly upstream
diff --git a/pkgs/by-name/dc/dcpomatic/libdcp.nix b/pkgs/by-name/dc/dcpomatic/libdcp.nix
index a454eadb8c25..862211684523 100644
--- a/pkgs/by-name/dc/dcpomatic/libdcp.nix
+++ b/pkgs/by-name/dc/dcpomatic/libdcp.nix
@@ -27,12 +27,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdcp";
-  version = "1.10.64";
+  version = "1.11.2";
 
   src = fetchgit {
     url = "https://git.carlh.net/git/libdcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aqTdMp6mUZF0uGb86WprVlHm7G8QovdH6VIet0YYYH0=";
+    hash = "sha256-dBDefd4P4/j18TlOYCwGiy6ccOe89KYs2gxW/+IYeOQ=";
   };
 
   # for some reason the version is not set properly upstream
diff --git a/pkgs/by-name/dc/dcpomatic/package.nix b/pkgs/by-name/dc/dcpomatic/package.nix
index 0827b96ec6ee..72f72b575c7f 100644
--- a/pkgs/by-name/dc/dcpomatic/package.nix
+++ b/pkgs/by-name/dc/dcpomatic/package.nix
@@ -49,12 +49,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dcpomatic";
-  version = "2.18.51";
+  version = "2.18.52";
 
   src = fetchgit {
     url = "https://git.carlh.net/git/dcpomatic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BIUcNYq9m6on1nxPHLGEdjHVZLYN9fu6lqgeLqtdw38=";
+    hash = "sha256-cO6DDtVpjOl9yzaP1YFvfFcIP5gg5LlVXxOMtQNBgwA=";
   };
 
   nativeBuildInputs = [
