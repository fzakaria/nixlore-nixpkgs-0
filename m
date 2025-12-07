From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 25.11.23.01 -> 25.12.05.03
Date: Sun, 07 Dec 2025 06:47:17 +0000
Message-ID: <468629.patch.d6d20ebdcb26@nixpkgs.nixlore.dev>
In-Reply-To: <468629@nixpkgs.nixlore.dev>
References: <468629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468629/commits/d6d20ebdcb262d7acc69089fb2608f1c13f03f50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 2e712f9739ee..7dd76f7043c1 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -31,9 +31,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "25.11.23.01";
-  buildId = "5322"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "d174daa9e53efda779c0fd131908e73306ff1dc5";
+  version = "25.12.05.03";
+  buildId = "5357"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "2959f60fc33a0bd5c3a6805f439bf69c02b3bbfe";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -44,7 +44,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-TpInYM6QRDgCFAo8wYzKAUbBtjUCGcAwq63pSgiqhJE=";
+    hash = "sha256-CMCFri8vfcgcU0Hy1KVTbYM7TLwLlHOJ6VSiEhKuWrA=";
   };
 
   nativeBuildInputs = [
