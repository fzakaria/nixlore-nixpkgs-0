From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-assets: 1.22.0-unstable-2026-10-01 -> 1.22.0-unstable-2026-11-09
Date: Fri, 13 Nov 2026 14:54:19 +0000
Message-ID: <587715.patch.329ddad85ac1@nixpkgs.nixlore.dev>
In-Reply-To: <587715@nixpkgs.nixlore.dev>
References: <587715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587715/commits/329ddad85ac10a43251ef52c75675717e2e57b0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-assets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-assets/package.nix b/pkgs/by-name/re/retroarch-assets/package.nix
index b4f74614d3ec..440a6ca7c760 100644
--- a/pkgs/by-name/re/retroarch-assets/package.nix
+++ b/pkgs/by-name/re/retroarch-assets/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "retroarch-assets";
-  version = "1.22.0-unstable-2026-10-01";
+  version = "1.22.0-unstable-2026-11-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "retroarch-assets";
-    rev = "d9f969054dc7fbb6fa89519036d2b971e0855b51";
-    hash = "sha256-y9jkM+Tn5mDzzkY4fvkNq5GKUt33o0nVF8SoLJCKIzY=";
+    rev = "8c918e2872482139273374ef4cc6c7aff34d7585";
+    hash = "sha256-QvhaUhBb8kjhd4AqzhQqFEOAksl13IkiPeOlkdKR630=";
   };
 
   makeFlags = [
