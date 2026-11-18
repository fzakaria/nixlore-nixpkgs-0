From: "Superredstone" <patrickcanal3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rufin: 0.17.1 -> 0.18.0
Date: Wed, 18 Nov 2026 17:59:58 +0000
Message-ID: <590013.patch.6ac2724de160@nixpkgs.nixlore.dev>
In-Reply-To: <590013@nixpkgs.nixlore.dev>
References: <590013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590013/commits/6ac2724de1605fe2e1876454a2427342c97679b1
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index 7644813b6abe..2a4bf722a489 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rufin";
-  version = "0.17.1";
+  version = "0.18.0";
 
   __structuredAttrs = true;
 
@@ -30,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "screwys";
     repo = "Rufin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ew0KiMZDLQJ+A7+dZFuAT6kS4tSSs2TPVkR8hKk++xs=";
+    hash = "sha256-O/6wvmFnD3lFWu4Mwtdo8Yn8Yxrw2dTDG7tTQTQZHDc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-LmJd70im2kZyAi8SUicqx2PfSHaZJyXYPrH7kXrLOos=";
+    hash = "sha256-fY/MiFJw9V9ZR/UZ+xy53Z+HA8HeZM1ZVYkdegnLcyE=";
   };
 
   strictDeps = true;
