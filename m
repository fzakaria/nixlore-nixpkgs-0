From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mask: use lua 5.5
Date: Mon, 05 Oct 2026 14:59:36 +0000
Message-ID: <570541.patch.89653a6dc1f6@nixpkgs.nixlore.dev>
In-Reply-To: <570541@nixpkgs.nixlore.dev>
References: <570541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570541/commits/89653a6dc1f6d53a7e106cd4766392b814990488
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mask/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mask/package.nix b/pkgs/by-name/ma/mask/package.nix
index f3c9c26e77b9..b3230418189d 100644
--- a/pkgs/by-name/ma/mask/package.nix
+++ b/pkgs/by-name/ma/mask/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 
   # tests
-  lua,
+  lua5_5,
   nodejs,
   php,
   python3,
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   nativeCheckInputs = [
-    lua
+    lua5_5
     nodejs
     php
     python3
