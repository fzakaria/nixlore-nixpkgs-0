From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita-unwrapped: 6.0.4 -> 6.0.4.1
Date: Wed, 07 Oct 2026 02:55:50 +0000
Message-ID: <571159.patch.e1e3abe4ccf7@nixpkgs.nixlore.dev>
In-Reply-To: <571159@nixpkgs.nixlore.dev>
References: <571159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571159/commits/e1e3abe4ccf7a5b35bdeb4addb59721489ff6c32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krita-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/krita-unwrapped/package.nix b/pkgs/by-name/kr/krita-unwrapped/package.nix
index a08ef57dd1cb..7ad8f214b2b4 100644
--- a/pkgs/by-name/kr/krita-unwrapped/package.nix
+++ b/pkgs/by-name/kr/krita-unwrapped/package.nix
@@ -37,10 +37,10 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "krita-unwrapped";
 
-  version = "6.0.4";
+  version = "6.0.4.1";
   src = fetchurl {
     url = "mirror://kde/stable/krita/${finalAttrs.version}/krita-${finalAttrs.version}.tar.gz";
-    hash = "sha256-kEFp/3Fz///8Jkuy7KQhRDGHGrPRfwtNRhz25BRo5ys=";
+    hash = "sha256-6v8AUhlYUDqh0+8SBtdeALV+1lmT6VNonwoEhQQn4tg=";
   };
 
   nativeBuildInputs = [
