From: "Carmine Paolino" <carmine@paolino.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hyprmoncfg: 1.16.1 -> 1.17.0
Date: Thu, 13 Aug 2026 09:29:14 +0000
Message-ID: <552223.patch.3a2d8e700d70@nixpkgs.nixlore.dev>
In-Reply-To: <552223@nixpkgs.nixlore.dev>
References: <552223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552223/commits/3a2d8e700d7043cdf8e8d3a5d71845fefc61ef2a
X-GitHub-Login: crmne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprmoncfg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprmoncfg/package.nix b/pkgs/by-name/hy/hyprmoncfg/package.nix
index fff5ef29aa40..b443dcd4d58b 100644
--- a/pkgs/by-name/hy/hyprmoncfg/package.nix
+++ b/pkgs/by-name/hy/hyprmoncfg/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "hyprmoncfg";
-  version = "1.16.1";
+  version = "1.17.0";
 
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ buildGoModule (finalAttrs: {
     owner = "crmne";
     repo = "hyprmoncfg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7wyghP1S7vauC2yJozaEg8ZfPgUNdgtaI4vq5XcTqGE=";
+    hash = "sha256-yvfQTIYDQwpbqEVuedYLzO0/L4F1SpbQ/5wSEQm5Of0=";
   };
 
   vendorHash = "sha256-gQbjvdKtO0hCXrs9RnWo1s0YeHf5W9t+8AgS2ELXlPo=";
