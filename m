From: "paczek654321" <paczek1024@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix formating errors
Date: Thu, 06 Aug 2026 03:30:00 +0000
Message-ID: <549739.patch.4de5bcfecb0a@nixpkgs.nixlore.dev>
In-Reply-To: <549739@nixpkgs.nixlore.dev>
References: <549739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549739/commits/4de5bcfecb0a47b5643ca1fb5eb2e817c1c59709
X-GitHub-Login: paczek654321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index e6a52f4f0489..5b1a0ded24cc 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -40,7 +40,7 @@
   krb5,
   wrapGAppsHook3,
   _experimental-update-script-combinators,
-  unzip
+  unzip,
 }:
 let
   version = "18";
@@ -69,8 +69,8 @@ let
     '';
   };
   justcefNative = fetchurl {
-	url = "https://static.grayjay.app/justcef/1/JustCefNative-linux-x64.zip";
-	hash = "sha256-LXOp+QZZcWBd8eP+BpK++AMBo9303+aIDEEYNVWekhE=";
+    url = "https://static.grayjay.app/justcef/1/JustCefNative-linux-x64.zip";
+    hash = "sha256-LXOp+QZZcWBd8eP+BpK++AMBo9303+aIDEEYNVWekhE=";
   };
 in
 buildDotnetModule (finalAttrs: {
@@ -96,7 +96,7 @@ buildDotnetModule (finalAttrs: {
     autoPatchelfHook
     wrapGAppsHook3
     copyDesktopItems
-	unzip
+    unzip
   ];
 
   dontWrapGApps = true;
@@ -143,10 +143,10 @@ buildDotnetModule (finalAttrs: {
   preBuild = ''
     rm -r Grayjay.ClientServer/wwwroot/web
     cp -r ${frontend} Grayjay.ClientServer/wwwroot/web
-	
-	mkdir -p JustCef/obj/justcef/net8.0/1/linux-x64
-  	cp ${justcefNative} \
-	JustCef/obj/justcef/net8.0/1/linux-x64/JustCefNative-linux-x64.zip
+
+    mkdir -p JustCef/obj/justcef/net8.0/1/linux-x64
+    cp ${justcefNative} \
+    JustCef/obj/justcef/net8.0/1/linux-x64/JustCefNative-linux-x64.zip
   '';
 
   postInstall = ''
