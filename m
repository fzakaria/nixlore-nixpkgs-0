From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprmoncfg: 1.22.1 -> 1.30.1
Date: Mon, 14 Sep 2026 04:12:17 +0000
Message-ID: <563086.patch.c4c75fe777bb@nixpkgs.nixlore.dev>
In-Reply-To: <563086@nixpkgs.nixlore.dev>
References: <563086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563086/commits/c4c75fe777bba69220e0b1cfd94a9d4d40bb62a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprmoncfg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprmoncfg/package.nix b/pkgs/by-name/hy/hyprmoncfg/package.nix
index f4c2a628b545..2b7c62c6c6c2 100644
--- a/pkgs/by-name/hy/hyprmoncfg/package.nix
+++ b/pkgs/by-name/hy/hyprmoncfg/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "hyprmoncfg";
-  version = "1.22.1";
+  version = "1.30.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "crmne";
     repo = "hyprmoncfg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G7H/xPfmAcrvyHID95UM9hTBAw5UHSFh3NEJjpsb+sQ=";
+    hash = "sha256-0wVEKbhBUPemwZvkWqXJiwgXZGz+txLZdGP9Cb6vkLo=";
   };
 
-  vendorHash = "sha256-gQbjvdKtO0hCXrs9RnWo1s0YeHf5W9t+8AgS2ELXlPo=";
+  vendorHash = "sha256-KDPXcRNojmIbn0X0dXIt+VZGv2AnI5URMaAO0ZgibNg=";
 
   # documentation helper, not meant to be installed
   excludedPackages = [ "scripts/capture-fixture" ];
