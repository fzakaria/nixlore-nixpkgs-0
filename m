From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] highlight: 4.20 -> 4.21
Date: Sun, 16 Aug 2026 00:47:26 +0000
Message-ID: <553169.patch.7e4b8eee1561@nixpkgs.nixlore.dev>
In-Reply-To: <553169@nixpkgs.nixlore.dev>
References: <553169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553169/commits/7e4b8eee1561a30a9a1e4e9d0bda9de40b78d899
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/highlight/package.nix b/pkgs/by-name/hi/highlight/package.nix
index 2477c463523e..1d23c8ae9b59 100644
--- a/pkgs/by-name/hi/highlight/package.nix
+++ b/pkgs/by-name/hi/highlight/package.nix
@@ -15,7 +15,7 @@
 let
   self = stdenv.mkDerivation (finalAttrs: {
     pname = "highlight";
-    version = "4.20";
+    version = "4.21";
 
     strictDeps = true;
     __structuredAttrs = true;
@@ -24,7 +24,7 @@ let
       owner = "saalen";
       repo = "highlight";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-fMIyMR9RA60hdy1eniJkvLHK+WJPuVehWMyS9Lt6iQ4=";
+      hash = "sha256-lIfaiVM6M6RN4DeTGTdASNavFljyDRpts3a+N6I2gJY=";
     };
 
     enableParallelBuilding = true;
