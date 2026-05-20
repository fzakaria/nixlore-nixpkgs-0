From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xnconvert: 1.105.0 -> 1.116.0
Date: Wed, 20 May 2026 10:12:42 +0000
Message-ID: <522197.patch.e3da2d6fab6b@nixpkgs.nixlore.dev>
In-Reply-To: <522197@nixpkgs.nixlore.dev>
References: <522197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522197/commits/e3da2d6fab6b84a3b095a6b5b19086542e95cc80
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xn/xnconvert/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xn/xnconvert/package.nix b/pkgs/by-name/xn/xnconvert/package.nix
index 6b62d59f5eed..1195ea288e23 100644
--- a/pkgs/by-name/xn/xnconvert/package.nix
+++ b/pkgs/by-name/xn/xnconvert/package.nix
@@ -30,15 +30,15 @@ let
       categories = [ "Graphics" ];
     }
   );
-  version = "1.105.0";
+  version = "1.116.0";
 in
 appimageTools.wrapType2 {
   pname = "xnconvert";
   inherit version;
 
   src = fetchurl {
-    url = "https://download.xnview.com/old_versions/XnConvert/XnConvert-${version}.glibc2.17-x86_64.AppImage";
-    hash = "sha256-eWQSUVxR3G3XbwBCht6LW3t3/N668jH4UqK5OnRY0ko=";
+    url = "https://download.xnview.com/versions/XnConvert/XnConvert-${version}.glibc2.34-x86_64.AppImage";
+    hash = "sha256-CYAo208cOKz67IVlyPlf9KH90WNX1jsK2sYI+0J1C8A=";
   };
 
   extraPkgs = pkgs: [
