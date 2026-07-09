From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl-jstest: 0.2.2-unstable-2025-11-28 -> 0.2.2-unstable-2026-07-03
Date: Thu, 09 Jul 2026 09:03:33 +0000
Message-ID: <539874.patch.92622d564a21@nixpkgs.nixlore.dev>
In-Reply-To: <539874@nixpkgs.nixlore.dev>
References: <539874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539874/commits/92622d564a218d05c5aa9766cafc93c3361a9784
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl-jstest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdl-jstest/package.nix b/pkgs/by-name/sd/sdl-jstest/package.nix
index e7b66c27ad24..7dfab17527c5 100644
--- a/pkgs/by-name/sd/sdl-jstest/package.nix
+++ b/pkgs/by-name/sd/sdl-jstest/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "sdl-jstest";
-  version = "0.2.2-unstable-2025-11-28";
+  version = "0.2.2-unstable-2026-07-03";
 
   src = fetchFromGitHub {
     owner = "Grumbel";
     repo = "sdl-jstest";
-    rev = "c3bb98945be0c6cb4ef54e9bbc1647a2b1bb4a6c";
-    hash = "sha256-1+8KkQj8mHkPP2lsMR3vl38FuphRTseL356/KBsFzfw=";
+    rev = "b8eae565aefa8f1723eb0a64be94de309525d204";
+    hash = "sha256-kS1FcoRUInVkksI2SKQ5oCnEYSZzpf3X+db1KmRzJwI=";
     fetchSubmodules = true;
   };
 
