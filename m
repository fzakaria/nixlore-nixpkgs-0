From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spinshare: 3.33.0 -> 3.35.1
Date: Tue, 10 Nov 2026 17:09:42 +0000
Message-ID: <586260.patch.7172b9b85daf@nixpkgs.nixlore.dev>
In-Reply-To: <586260@nixpkgs.nixlore.dev>
References: <586260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586260/commits/7172b9b85daf86de32c39b6569618b22a23a991d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spinshare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spinshare/package.nix b/pkgs/by-name/sp/spinshare/package.nix
index 216b36a31982..2a1d993f3961 100644
--- a/pkgs/by-name/sp/spinshare/package.nix
+++ b/pkgs/by-name/sp/spinshare/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "spinshare";
-  version = "3.33.0";
+  version = "3.35.1";
 
   src = fetchurl {
     url = "https://github.com/SpinShare/client-next/releases/download/v${version}/SpinShare-${version}-x64.AppImage";
-    hash = "sha256-/hMKO4MjfkivUueJtM+/RydmGfhn3ZGI4meEX2BLiH4=";
+    hash = "sha256-INAWYTzMCbtldkaruQFZN2CqkULbrSA6xzmb9IfvvCg=";
   };
 
   appimageContents = appimageTools.extract {
