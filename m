From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mixing-station: 3.1.3 -> 3.2.0
Date: Wed, 30 Sep 2026 00:44:46 +0000
Message-ID: <568443.patch.2092bf00074b@nixpkgs.nixlore.dev>
In-Reply-To: <568443@nixpkgs.nixlore.dev>
References: <568443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568443/commits/2092bf00074bc340a4dd177085c0677131c6a251
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixing-station/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mixing-station/package.nix b/pkgs/by-name/mi/mixing-station/package.nix
index a5e275440858..36d72bb7bfce 100644
--- a/pkgs/by-name/mi/mixing-station/package.nix
+++ b/pkgs/by-name/mi/mixing-station/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mixing-station";
-  version = "3.1.3";
+  version = "3.2.0";
 
   src = fetchzip {
     url = "https://mixingstation.app/backend/api/web/download/archive/mixing-station-pc/update/${finalAttrs.version}";
     name = "mixing-station-${finalAttrs.version}.zip";
     extension = "zip";
-    hash = "sha256-5fdN3gv16KFZeBcSA15cnYZP9JhVSvyedkPJ03dqLg0=";
+    hash = "sha256-RJoAesvJeU2YZxfTUypW6TaOO9qEYYZLBNgx3gU77us=";
     stripRoot = false;
   };
 
