From: "t-monaghan" <tom.monaghan@cultureamp.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shortcat: adds t-monaghan to maintainers
Date: Tue, 12 Aug 2025 04:28:23 +0000
Message-ID: <432990.patch.84a762ee6c7f@nixpkgs.nixlore.dev>
In-Reply-To: <432990@nixpkgs.nixlore.dev>
References: <432990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432990/commits/84a762ee6c7f168dc3c19d80cf29d6bf8594c62c
X-GitHub-Login: t-monaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shortcat/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shortcat/package.nix b/pkgs/by-name/sh/shortcat/package.nix
index b8022c3fcc7a..b853926c0807 100644
--- a/pkgs/by-name/sh/shortcat/package.nix
+++ b/pkgs/by-name/sh/shortcat/package.nix
@@ -5,7 +5,6 @@
   unzip,
   ...
 }:
-
 stdenv.mkDerivation rec {
   pname = "shortcat";
   version = "0.11.4";
@@ -29,7 +28,7 @@ stdenv.mkDerivation rec {
     homepage = "https://shortcat.app/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     platforms = platforms.darwin;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ t-monaghan ];
     license = licenses.unfreeRedistributable;
   };
 }
