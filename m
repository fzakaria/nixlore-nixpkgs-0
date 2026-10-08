From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] common-proxies: 3.1.0 -> 3.2.0
Date: Thu, 08 Oct 2026 00:51:56 +0000
Message-ID: <571565.patch.508cf7cc2b23@nixpkgs.nixlore.dev>
In-Reply-To: <571565@nixpkgs.nixlore.dev>
References: <571565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571565/commits/508cf7cc2b23d43265120587edfec7c4d148d9cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/common-proxies/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/common-proxies/package.nix b/pkgs/by-name/co/common-proxies/package.nix
index dc5a24307898..44e2e6f2fe7e 100644
--- a/pkgs/by-name/co/common-proxies/package.nix
+++ b/pkgs/by-name/co/common-proxies/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "common-proxies";
-  version = "3.1.0";
+  version = "3.2.0";
 
   src = fetchFromCodeberg {
     owner = "UnifiedPush";
     repo = "common-proxies";
     rev = finalAttrs.version;
-    hash = "sha256-VRxwEsQt1LlcMIMEkGqkVtMrqJ7f4tYh3OExE9VITh4=";
+    hash = "sha256-GUZ6/GpxqhhHFsq/DIWaNhipKfJCKr4t8ptMOhZxGkc=";
   };
 
-  vendorHash = "sha256-rGsSuO7cnb9e4A1SnIwfgfz4vu18JzxKtLnDfCSQqck=";
+  vendorHash = "sha256-qIfca8ebt6+i27X2Gt0m39cmddA5ucbxQmQUyQoItd0=";
 
   __structuredAttrs = true;
   strictDeps = true;
