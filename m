From: "ken.huang1" <ken.huang1@ecoflow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snipaste: 2.10.8 -> 2.11.3
Date: Sun, 21 Jun 2026 04:23:09 +0000
Message-ID: <533819.patch.7b8af507305f@nixpkgs.nixlore.dev>
In-Reply-To: <533819@nixpkgs.nixlore.dev>
References: <533819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533819/commits/7b8af507305fc4665d8244b2d1521261eabe1c3d
X-GitHub-Login: kenis1108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.snipaste.com/linux_version
---
 pkgs/by-name/sn/snipaste/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snipaste/package.nix b/pkgs/by-name/sn/snipaste/package.nix
index d263602fad1e..ef3f7c16cd09 100644
--- a/pkgs/by-name/sn/snipaste/package.nix
+++ b/pkgs/by-name/sn/snipaste/package.nix
@@ -5,10 +5,10 @@
 }:
 let
   pname = "snipaste";
-  version = "2.10.8";
+  version = "2.11.3";
   src = fetchurl {
     url = "https://download.snipaste.com/archives/Snipaste-${version}-x86_64.AppImage";
-    hash = "sha256-Ieitxc1HPjqBpf7/rREKca+U0srE+q/s8mz+9Vhczk0=";
+    hash = "sha256-6ARv8gRbZoul+sbXc9g3MTE6TwC6FxFHxvoaE4UkAzQ=";
   };
   contents = appimageTools.extract { inherit pname version src; };
 in
