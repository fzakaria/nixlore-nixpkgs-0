From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frozen-containers: 1.2.0-unstable-2025-07-29 -> 1.2.0-unstable-2026-04-20
Date: Mon, 27 Apr 2026 04:33:25 +0000
Message-ID: <513866.patch.280941081322@nixpkgs.nixlore.dev>
In-Reply-To: <513866@nixpkgs.nixlore.dev>
References: <513866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513866/commits/28094108132259deff5e2bb381062c04d94ff006
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frozen-containers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frozen-containers/package.nix b/pkgs/by-name/fr/frozen-containers/package.nix
index 89ff0ad6c745..3ef8e7dca1d0 100644
--- a/pkgs/by-name/fr/frozen-containers/package.nix
+++ b/pkgs/by-name/fr/frozen-containers/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation {
   pname = "frozen-containers";
-  version = "1.2.0-unstable-2025-07-29";
+  version = "1.2.0-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "serge-sans-paille";
     repo = "frozen";
-    rev = "61dce5ae18ca59931e27675c468e64118aba8744";
-    hash = "sha256-zIczBSRDWjX9hcmYWYkbWY3NAAQwQtKhMTeHlYp4BKk=";
+    rev = "b07a5c8187bc3e6f1461efab89fe07f467e300db";
+    hash = "sha256-eZdiLKUcx1MTcW+HyoRi6U/lUbs/qAQhRw0wX3tpUjY=";
   };
 
   nativeBuildInputs = [ cmake ];
