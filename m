From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtorganizer-mkcal: 0-unstable-2025-04-24 -> 0-unstable-2026-06-06
Date: Sun, 07 Jun 2026 15:00:15 +0000
Message-ID: <529166.patch.a9bc0bce98a8@nixpkgs.nixlore.dev>
In-Reply-To: <529166@nixpkgs.nixlore.dev>
References: <529166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529166/commits/a9bc0bce98a81afb5cfa988211297fdfe0831118
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtorganizer-mkcal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qt/qtorganizer-mkcal/package.nix b/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
index 7768bafc85a4..15451c6981c4 100644
--- a/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
+++ b/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtorganizer-mkcal";
-  version = "0-unstable-2025-04-24";
+  version = "0-unstable-2026-06-06";
 
   src = fetchFromGitHub {
     owner = "dcaliste";
     repo = "qtorganizer-mkcal";
-    rev = "45906b1df8ad758a824369873f423d9e0c457fbf";
-    hash = "sha256-sgYCO8LxBFhMkjGnKVvOx2d4hyw9Oa5lbu6LKhuwl8s=";
+    rev = "6efa089553ccc3c44ada8fd2fe1349a004d4f619";
+    hash = "sha256-vycfq5meq+u7Ntv0n1XrcqlZfjU7flfQAi17vZId6Ww=";
   };
 
   postPatch = ''
