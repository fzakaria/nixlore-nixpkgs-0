From: "error" <github@undefinedbehavior.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbkvm: update package to version 0.3.1
Date: Mon, 23 Feb 2026 16:00:30 +0000
Message-ID: <493377.patch.535b48a4896e@nixpkgs.nixlore.dev>
In-Reply-To: <493377@nixpkgs.nixlore.dev>
References: <493377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493377/commits/535b48a4896e0f497367a131c950918bf38534dd
X-GitHub-Login: Error-undef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbkvm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/us/usbkvm/package.nix b/pkgs/by-name/us/usbkvm/package.nix
index 76ec6030d3d7..c8f630572862 100644
--- a/pkgs/by-name/us/usbkvm/package.nix
+++ b/pkgs/by-name/us/usbkvm/package.nix
@@ -17,11 +17,11 @@
 }:
 
 let
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchzip {
     url = "https://github.com/carrotIndustries/usbkvm/releases/download/v${version}/usbkvm-v${version}.tar.gz";
-    hash = "sha256-urexPODXU69QfSRHtJVpoDx/6mbPcv6EQ3mR0VRHNiY=";
+    hash = "sha256-xTBrUI6U6W//Sb1UrIGAWHEeT7LToz7znBW0B4Rs520=";
   };
 
   ms-tools-lib = buildGoModule {
