From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns-recursor: 5.2.2 -> 5.2.5
Date: Sun, 10 Aug 2025 18:35:42 +0000
Message-ID: <432587.patch.c07cf1330224@nixpkgs.nixlore.dev>
In-Reply-To: <432587@nixpkgs.nixlore.dev>
References: <432587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432587/commits/c07cf133022452f2f5aeba8d95da0a60833c8188
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9138b45a0fd3a438b7153bf26e695a3828ef949b)
---
 pkgs/by-name/pd/pdns-recursor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
index 125c5110c118..e9dc28431bc0 100644
--- a/pkgs/by-name/pd/pdns-recursor/package.nix
+++ b/pkgs/by-name/pd/pdns-recursor/package.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns-recursor";
-  version = "5.2.2";
+  version = "5.2.5";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/pdns-recursor-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-+clSdCMe48XJQZf20FAR1Vq/BrKTdTW6jnjiTqT7vW4=";
+    hash = "sha256-qKZXp6vW6dI3zdJnU/fc9czVuMSKyBILCNK41XodhWo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
