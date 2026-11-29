From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanillara: 0-unstable-2026-11-13 -> 0-unstable-2026-11-18
Date: Sun, 29 Nov 2026 16:51:42 +0000
Message-ID: <595120.patch.df1465eb3099@nixpkgs.nixlore.dev>
In-Reply-To: <595120@nixpkgs.nixlore.dev>
References: <595120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595120/commits/df1465eb3099b7aac00a5c30071c1e11e1393f2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vanillatd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
index b7e80a51363f..373609bbe787 100644
--- a/pkgs/by-name/va/vanillatd/package.nix
+++ b/pkgs/by-name/va/vanillatd/package.nix
@@ -33,13 +33,13 @@ assert lib.assertOneOf "appName" appName [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = appName;
-  version = "0-unstable-2026-11-13";
+  version = "0-unstable-2026-11-18";
 
   src = fetchFromGitHub {
     owner = "TheAssemblyArmada";
     repo = "Vanilla-Conquer";
-    rev = "29e68a39dbe86a48ae54976d3e9b27c6b2ab26ee";
-    hash = "sha256-fwKLH0W0p8jVjvKaOFVAWxLvR32QFVRn43+Ucxe+kxc=";
+    rev = "9103a8e5aa9189ac222b74b5e439d0ae2c4fc39a";
+    hash = "sha256-GPnUord3F8IeRQaFmdAk2GxBJJ/QJmwLnvW5IycmL8U=";
 
   };
 
