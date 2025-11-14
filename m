From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sparrow: zulu24 -> zulu25
Date: Fri, 14 Nov 2025 21:08:23 +0000
Message-ID: <461707.patch.d1d3bee38ab9@nixpkgs.nixlore.dev>
In-Reply-To: <461707@nixpkgs.nixlore.dev>
References: <461707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461707/commits/d1d3bee38ab9d59fd96b105c5ebc9a7882399653
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparrow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index 2533b628abe7..c31e9efeed4f 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -7,7 +7,7 @@
   makeDesktopItem,
   copyDesktopItems,
   autoPatchelfHook,
-  zulu24,
+  zulu25,
   gtk3,
   gsettings-desktop-schemas,
   writeScript,
@@ -27,7 +27,7 @@ let
   pname = "sparrow";
   version = "2.2.3";
 
-  openjdk = zulu24.override { enableJavaFX = true; };
+  openjdk = zulu25.override { enableJavaFX = true; };
 
   sparrowArch =
     {
