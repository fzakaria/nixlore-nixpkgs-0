From: "Yuri" <hi@yuri.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] feishin 0.20.1 -> 0.21.2
Date: Mon, 24 Nov 2025 10:39:30 +0000
Message-ID: <464527.patch.af35832bdeef@nixpkgs.nixlore.dev>
In-Reply-To: <464527@nixpkgs.nixlore.dev>
References: <464527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464527/commits/af35832bdeef80d96e7ab785f3d7dc20d4670fed
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a38cdcdf945da4b478fd5b5f01a5375d466269e2)
---
 pkgs/by-name/fe/feishin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 2cd90e0c8cd9..ed119794589a 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -13,13 +13,13 @@
 }:
 let
   pname = "feishin";
-  version = "0.20.1";
+  version = "0.21.2";
 
   src = fetchFromGitHub {
     owner = "jeffvli";
     repo = "feishin";
     tag = "v${version}";
-    hash = "sha256-WJMaLMrv6LSw/wxn7EZOSYqwAlgW3UkeYvxV4vEkCfM=";
+    hash = "sha256-F5m0hsN1BLfiUcl2Go54bpFnN8ktn6Rqa/df1xxoCA4=";
   };
 
   electron = electron_36;
@@ -40,7 +40,7 @@ buildNpmPackage {
       src
       ;
     fetcherVersion = 2;
-    hash = "sha256-8di4WZ30oE4q3l8Nthgihk6q+ob/Mz/UrofrtsLFzhc=";
+    hash = "sha256-5jEXdQMZ6a0JuhjPS1eZOIGsIGQHd6nKPI02eeR35pg=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
