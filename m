From: "Nia" <hakase@litdevs.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raycast: 2.2.0.0 -> 2.3.1.0
Date: Thu, 10 Sep 2026 08:16:54 +0000
Message-ID: <561840.patch.126718b1f493@nixpkgs.nixlore.dev>
In-Reply-To: <561840@nixpkgs.nixlore.dev>
References: <561840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561840/commits/126718b1f493158e6f15bb3070f330cab4b5babf
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raycast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index f310da91ddca..d6c1823bc474 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -11,15 +11,15 @@
 
 stdenvNoCC.mkDerivation {
   pname = "raycast";
-  version = "2.2.0.0";
+  version = "2.3.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     name = "Raycast.dmg";
-    url = "https://x-r2.raycast-releases.com/Raycast_2.2.0.0_52fdfad707_arm64.dmg";
-    hash = "sha256-oxIui7wC2rNV99mU6CWU2PyN2PpaxHbsanQop8+88rI=";
+    url = "https://x-r2.raycast-releases.com/Raycast_2.3.1.0_860512aaa4_arm64.dmg";
+    hash = "sha256-mvkDrula9V5fhEt7R8d3QM/DD+UM6eN7qy95RlhKDsg=";
   };
 
   dontPatch = true;
