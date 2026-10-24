From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] twenty: 2.54.0 -> 2.57.1
Date: Sat, 24 Oct 2026 18:41:56 +0000
Message-ID: <578427.patch.24b1db1af052@nixpkgs.nixlore.dev>
In-Reply-To: <578427@nixpkgs.nixlore.dev>
References: <578427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578427/commits/24b1db1af052dc186922cc1d29fd099d53bd31ea
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twenty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/twenty/package.nix b/pkgs/by-name/tw/twenty/package.nix
index dbe518b8c651..ebbe6a4540c5 100644
--- a/pkgs/by-name/tw/twenty/package.nix
+++ b/pkgs/by-name/tw/twenty/package.nix
@@ -16,7 +16,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "twenty";
-  version = "2.54.0";
+  version = "2.57.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "twentyhq";
     repo = "twenty";
     tag = "twenty/v${finalAttrs.version}";
-    hash = "sha256-SuJzNUpwjQKQImIk9Ql+qrl47Rzmbh0WDjMaWyRxlxU=";
+    hash = "sha256-2WKHruo+99YPtfGFOIjAgA4aDv2KOOwMPDAh2OmTiSI=";
   };
 
   postPatch = ''
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-vMNw1/FG0PZbUv2ixtVtJ/Y9X0OIbpupKXlcX4HGhfQ=";
+    hash = "sha256-ISUekovoes5ph6gXXGDKXRklMTuz/O5PY50jg3U6mzw=";
   };
 
   preBuild = ''
