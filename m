From: "Johannes Fleck" <jfleck@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artisan: 4.0.2 -> 4.2.0
Date: Thu, 17 Sep 2026 20:26:39 +0000
Message-ID: <564327.patch.22dc41ec5f55@nixpkgs.nixlore.dev>
In-Reply-To: <564327@nixpkgs.nixlore.dev>
References: <564327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564327/commits/22dc41ec5f551abf198713fff388e055f2b3eefa
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artisan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
index ac579b8dec1f..e5186f9afc12 100644
--- a/pkgs/by-name/ar/artisan/package.nix
+++ b/pkgs/by-name/ar/artisan/package.nix
@@ -6,11 +6,11 @@
 }:
 let
   pname = "artisan";
-  version = "4.0.2";
+  version = "4.2.0";
 
   src = fetchurl {
     url = "https://github.com/artisan-roaster-scope/artisan/releases/download/v${version}/${pname}-linux-${version}.AppImage";
-    hash = "sha256-KmjqM3gYpxxjEBaXjF5zvL8bgfgD8IKvAX0xYf29J48=";
+    hash = "sha256-4vhdx97Y8ntj4HU2T/pHq/ZgioeY0yi+ydVcDFrHRrQ=";
   };
 
   appimageContents = appimageTools.extract {
@@ -26,7 +26,7 @@ appimageTools.wrapType2 {
   '';
 
   passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex=v([\\d.]+)" ];
+    extraArgs = [ "--version-regex=v([\\d.]+)$" ];
   };
 
   meta = {
