From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libe57format: 3.3.0 -> 3.4.1
Date: Sun, 23 Aug 2026 21:57:21 +0000
Message-ID: <555869.patch.ad6d34214fac@nixpkgs.nixlore.dev>
In-Reply-To: <555869@nixpkgs.nixlore.dev>
References: <555869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555869/commits/ad6d34214fac3acb4afde14d8db42e0886e1e22c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libe57format/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libe57format/package.nix b/pkgs/by-name/li/libe57format/package.nix
index b52b0336cc5a..8ced26b9c581 100644
--- a/pkgs/by-name/li/libe57format/package.nix
+++ b/pkgs/by-name/li/libe57format/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libe57format";
-  version = "3.3.0";
+  version = "3.4.1";
 
   src = fetchFromGitHub {
     owner = "asmaloney";
     repo = "libE57Format";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rEX251cgb6GMToGzcZcwDzjLZBGcwN8+ij1nCIpK2ZE=";
+    hash = "sha256-HzlQ9Jy/Nx9X7OMx7Hcu4rgxBRCDtDcnySK9aHWSv7Y=";
   };
 
   postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
