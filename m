From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] twenty: 2.57.1 -> 2.60.0
Date: Mon, 30 Nov 2026 20:10:46 +0000
Message-ID: <595770.patch.bd48a3fbb581@nixpkgs.nixlore.dev>
In-Reply-To: <595770@nixpkgs.nixlore.dev>
References: <595770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595770/commits/bd48a3fbb581951e0f06c9cc19e7b26ab98bbaf8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2879df8b1669d58c6c7af86f465e01d82cb8eafa)
---
 pkgs/by-name/tw/twenty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/twenty/package.nix b/pkgs/by-name/tw/twenty/package.nix
index ebbe6a4540c5..e354331ab3b2 100644
--- a/pkgs/by-name/tw/twenty/package.nix
+++ b/pkgs/by-name/tw/twenty/package.nix
@@ -16,7 +16,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "twenty";
-  version = "2.57.1";
+  version = "2.60.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "twentyhq";
     repo = "twenty";
     tag = "twenty/v${finalAttrs.version}";
-    hash = "sha256-2WKHruo+99YPtfGFOIjAgA4aDv2KOOwMPDAh2OmTiSI=";
+    hash = "sha256-Ek50nLLoz1jTAZRksZXsf7Pcs+F7Ae+MbBmEcT9ppjc=";
   };
 
   postPatch = ''
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-ISUekovoes5ph6gXXGDKXRklMTuz/O5PY50jg3U6mzw=";
+    hash = "sha256-t0HcxyvmLtWSGb/ECIyniVCWsd5G3sRHGcERfmBQEuM=";
   };
 
   preBuild = ''
