From: "Eleina Mironia" <ellie@eleina.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio6: 6.1.3 -> 6.1.4
Date: Wed, 14 Oct 2026 02:37:36 +0000
Message-ID: <573849.patch.f91e679bb1ee@nixpkgs.nixlore.dev>
In-Reply-To: <573849@nixpkgs.nixlore.dev>
References: <573849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573849/commits/f91e679bb1ee154d365e9c300623c90018e24e57
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwig-studio6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
index a51bd7af5ec6..a4931f31598b 100644
--- a/pkgs/by-name/bi/bitwig-studio6/package.nix
+++ b/pkgs/by-name/bi/bitwig-studio6/package.nix
@@ -38,12 +38,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bitwig-studio6";
-  version = "6.1.3";
+  version = "6.1.4";
 
   src = fetchurl {
     name = "bitwig-studio-${finalAttrs.version}.deb";
     url = "https://www.bitwig.com/dl/Bitwig%20Studio/${finalAttrs.version}/installer_linux";
-    hash = "sha256-PqsolH15g6wiv7hnYK6XcaSBFQ/axElYEGvgl5qToJk=";
+    hash = "sha256-+tfRNwaXlyPTw+yvUJ2Bz7tJw5qWv/Xqsrx16u8QgXU=";
   };
 
   strictDeps = true;
