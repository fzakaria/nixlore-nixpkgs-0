From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volanta: 1.18.0 -> 1.18.1
Date: Wed, 05 Aug 2026 09:46:58 +0000
Message-ID: <549470.patch.5f6fb8c82664@nixpkgs.nixlore.dev>
In-Reply-To: <549470@nixpkgs.nixlore.dev>
References: <549470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549470/commits/5f6fb8c82664e42f69a986b01dedf2c264b43ce1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volanta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/volanta/package.nix b/pkgs/by-name/vo/volanta/package.nix
index 3ab0ca280177..5c68778ff6f9 100644
--- a/pkgs/by-name/vo/volanta/package.nix
+++ b/pkgs/by-name/vo/volanta/package.nix
@@ -9,11 +9,11 @@
 }:
 let
   pname = "volanta";
-  version = "1.18.0";
-  build = "c424ced6";
+  version = "1.18.1";
+  build = "1dffdcab";
   src = fetchurl {
     url = "https://cdn.volanta.app/software/volanta-app/${version}-${build}/volanta-${version}.AppImage";
-    hash = "sha256-pWelgQ3NVUGVoHfa5xL3MI0ajldO3s3V/Zdu9qxA9sM=";
+    hash = "sha256-sNrTus5AstRy9eHJhiXADotGpcjpARczpKX3DuYqSco=";
   };
   appImageContents = appimageTools.extract { inherit pname version src; };
 in
