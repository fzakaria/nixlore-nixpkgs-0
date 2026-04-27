From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owi: 0.2-unstable-2026-04-12 -> 0.2-unstable-2026-04-27
Date: Mon, 27 Apr 2026 14:36:09 +0000
Message-ID: <514053.patch.5b63163c4103@nixpkgs.nixlore.dev>
In-Reply-To: <514053@nixpkgs.nixlore.dev>
References: <514053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514053/commits/5b63163c4103edc86072e03291c20ef1fe6bc912
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index abc86ccf0112..483ff4f0e428 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -15,14 +15,14 @@ let
 in
 ocamlPackages.buildDunePackage {
   pname = "owi";
-  version = "0.2-unstable-2026-04-12";
+  version = "0.2-unstable-2026-04-27";
 
   src = fetchFromGitHub {
     owner = "ocamlpro";
     repo = "owi";
-    rev = "cd54ee715561dc40c9338a16d37eabaa65cbbeaf";
+    rev = "1a26145d95835096b3e86e8b2376c5650159b6c6";
     fetchSubmodules = true;
-    hash = "sha256-ET/UHwQ0wwXtP1CzAksPi7BRJXyefE4qvi+2r1vl3OI=";
+    hash = "sha256-xVNz9B3a6khlA7omv1+vJDreLrVNAFpcLBxPPx36/5E=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
