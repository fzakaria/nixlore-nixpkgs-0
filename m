From: "Carmine Paolino" <carmine@paolino.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprmoncfg: 1.8.0 -> 1.9.0
Date: Wed, 05 Aug 2026 16:39:55 +0000
Message-ID: <549587.patch.5df11d9b7d62@nixpkgs.nixlore.dev>
In-Reply-To: <549587@nixpkgs.nixlore.dev>
References: <549587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549587/commits/5df11d9b7d62b2dc497b48719fd9f709188514a6
X-GitHub-Login: crmne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprmoncfg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprmoncfg/package.nix b/pkgs/by-name/hy/hyprmoncfg/package.nix
index 4d64d3739a57..71b5fac8b21d 100644
--- a/pkgs/by-name/hy/hyprmoncfg/package.nix
+++ b/pkgs/by-name/hy/hyprmoncfg/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "hyprmoncfg";
-  version = "1.8.0";
+  version = "1.9.0";
 
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ buildGoModule (finalAttrs: {
     owner = "crmne";
     repo = "hyprmoncfg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hu3ekA4wAp83DE2v00B2n5gsZt2iSv0/OWbg5Mwo4gY=";
+    hash = "sha256-YHJHW1ArHRhx4RKtwUmIrsMvEyTEZEjDuEXXgc98/ys=";
   };
 
   vendorHash = "sha256-gQbjvdKtO0hCXrs9RnWo1s0YeHf5W9t+8AgS2ELXlPo=";
