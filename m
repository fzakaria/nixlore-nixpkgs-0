From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanillara: 0-unstable-2026-07-16 -> 0-unstable-2026-11-13
Date: Wed, 18 Nov 2026 07:22:01 +0000
Message-ID: <589787.patch.9cd98a54d9ba@nixpkgs.nixlore.dev>
In-Reply-To: <589787@nixpkgs.nixlore.dev>
References: <589787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589787/commits/9cd98a54d9ba9a222d9f1c7941f0085e470016a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vanillatd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
index b26f6fe4606f..b7e80a51363f 100644
--- a/pkgs/by-name/va/vanillatd/package.nix
+++ b/pkgs/by-name/va/vanillatd/package.nix
@@ -33,13 +33,13 @@ assert lib.assertOneOf "appName" appName [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = appName;
-  version = "0-unstable-2026-07-16";
+  version = "0-unstable-2026-11-13";
 
   src = fetchFromGitHub {
     owner = "TheAssemblyArmada";
     repo = "Vanilla-Conquer";
-    rev = "ce83b59edd99cccac6cebaae054ca04962c744b7";
-    hash = "sha256-jjiqW3J1XQr4+cNd86yXO0dFpt5VEKmxtMywBjTceTc=";
+    rev = "29e68a39dbe86a48ae54976d3e9b27c6b2ab26ee";
+    hash = "sha256-fwKLH0W0p8jVjvKaOFVAWxLvR32QFVRn43+Ucxe+kxc=";
 
   };
 
