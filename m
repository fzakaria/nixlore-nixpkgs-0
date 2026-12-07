From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/51] ripasso-cursive: pin nettle_3
Date: Mon, 07 Dec 2026 22:58:15 +0000
Message-ID: <598990.patch.8440bf6c742b@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/8440bf6c742b391808520bfb13d805b548986397
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripasso-cursive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
index fb5e4b50300b..47ce314f2a51 100644
--- a/pkgs/by-name/ri/ripasso-cursive/package.nix
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -13,7 +13,7 @@
 
   # buildInputs
   libgpg-error,
-  nettle,
+  nettle_3,
   openssl,
   libxcb,
 
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     gpgme
     libgpg-error
-    nettle
+    nettle_3
     openssl
     libxcb
   ];
