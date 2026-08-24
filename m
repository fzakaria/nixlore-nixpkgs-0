From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] apio-udev-rules: 0.9.5 -> 1.5.0
Date: Mon, 24 Aug 2026 09:34:06 +0000
Message-ID: <556004.patch.745ad533d2e0@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/745ad533d2e0b94e7ae68cf68229659660bfb9a1
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apio-udev-rules/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apio-udev-rules/package.nix b/pkgs/by-name/ap/apio-udev-rules/package.nix
index b06e489dfb5e..8187433cfc6f 100644
--- a/pkgs/by-name/ap/apio-udev-rules/package.nix
+++ b/pkgs/by-name/ap/apio-udev-rules/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "apio-udev-rules";
-  version = "0.9.5";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "FPGAwars";
     repo = "apio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VU4tOszGkw20DWW2SerFsnjFiSkrSwqBcwosGnHJfU8=";
+    hash = "sha256-tdsp7cBmZ2RjGJxtDre8v7Xw8KUmJs6YiOG80DUwd/A=";
   };
 
   dontBuild = true;
