From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jet-pilot: 2.3.1 -> 2.4.0
Date: Thu, 26 Nov 2026 22:57:53 +0000
Message-ID: <593894.patch.06ff415e391b@nixpkgs.nixlore.dev>
In-Reply-To: <593894@nixpkgs.nixlore.dev>
References: <593894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593894/commits/06ff415e391b616bbac5718bcd7bb2048a66d0e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jet-pilot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jet-pilot/package.nix b/pkgs/by-name/je/jet-pilot/package.nix
index 3d6e4f4de84b..fedf21c8e875 100644
--- a/pkgs/by-name/je/jet-pilot/package.nix
+++ b/pkgs/by-name/je/jet-pilot/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "jet-pilot";
-  version = "2.3.1";
+  version = "2.4.0";
 
   src = fetchurl {
     url = "https://github.com/unxsist/jet-pilot/releases/download/v${version}/JET.Pilot_${version}_amd64.AppImage";
-    hash = "sha256-LK1oxxlM/5j95pHyxIRXsM5LDxC2mSUdrfGhp85aw08=";
+    hash = "sha256-g8GC1uqZsn4uyYt9bH9OHnSWYbxaYRdXNVjzCbyP9Zw=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
