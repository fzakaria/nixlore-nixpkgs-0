From: "Julien Dehos" <dehos@univ-littoral.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppcms: migrate to pcre2
Date: Mon, 01 Jun 2026 10:28:58 +0000
Message-ID: <526694.patch.3c4dc11eb336@nixpkgs.nixlore.dev>
In-Reply-To: <526694@nixpkgs.nixlore.dev>
References: <526694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526694/commits/3c4dc11eb3362f55a74c4893e55060e70fa92fdf
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cppcms/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cppcms/package.nix b/pkgs/by-name/cp/cppcms/package.nix
index ef6dc5c8e270..4cf92c1bac6e 100644
--- a/pkgs/by-name/cp/cppcms/package.nix
+++ b/pkgs/by-name/cp/cppcms/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   cmake,
-  pcre,
+  pcre2,
   zlib,
   python3,
   openssl,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
   buildInputs = [
-    pcre
+    pcre2
     zlib
     openssl
   ];
