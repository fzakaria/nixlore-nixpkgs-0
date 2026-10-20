From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptoscan: 1.4.0 -> 1.5.0
Date: Tue, 20 Oct 2026 00:44:10 +0000
Message-ID: <576173.patch.699c301e1c6e@nixpkgs.nixlore.dev>
In-Reply-To: <576173@nixpkgs.nixlore.dev>
References: <576173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576173/commits/699c301e1c6e70ac3c15d1352afd1e36cd6052d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptoscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/cryptoscan/package.nix b/pkgs/by-name/cr/cryptoscan/package.nix
index f289fbf973cf..5e998862a908 100644
--- a/pkgs/by-name/cr/cryptoscan/package.nix
+++ b/pkgs/by-name/cr/cryptoscan/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "cryptoscan";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "csnp";
     repo = "cryptoscan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-94pVrxjnyZhhYrXFy5XzEpHbo79YIQdLm4T2HsDPJLg=";
+    hash = "sha256-P+SZAlOHDqNrf+d85wc/WBYBxEKg+j+/7H2014h7Aso=";
   };
 
   vendorHash = "sha256-komX1AmHt2NoF1x6xsNa2RFkfVzOXfYEMPhT0zwMxjw=";
