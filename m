From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowenv: 3.6.0 -> 4.0.0
Date: Fri, 04 Dec 2026 19:14:54 +0000
Message-ID: <597613.patch.1135855607e5@nixpkgs.nixlore.dev>
In-Reply-To: <597613@nixpkgs.nixlore.dev>
References: <597613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597613/commits/1135855607e5b087dd7c2c2f60b8147d60518186
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadowenv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadowenv/package.nix b/pkgs/by-name/sh/shadowenv/package.nix
index 53da14b944c5..ebbb92364726 100644
--- a/pkgs/by-name/sh/shadowenv/package.nix
+++ b/pkgs/by-name/sh/shadowenv/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "shadowenv";
-  version = "3.6.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "Shopify";
     repo = "shadowenv";
     rev = finalAttrs.version;
-    hash = "sha256-j1NfMLFmcKQWue6IYdfTnWWkxET4PahkjBNknOAkLsU=";
+    hash = "sha256-FJgrzTVGQrQgdPVnmneNj1peuCYfih/+FjyFIYS9fLg=";
   };
 
-  cargoHash = "sha256-fJ12sIYkCfenrh7Bw/xOsLT8chABTwaICr6mXt0UGF0=";
+  cargoHash = "sha256-PdMTgK7A1emWuBCPfogwxmUdyanWUgGD7RtgPIljcDg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
