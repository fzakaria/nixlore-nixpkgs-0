From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcdemu: 3.3.0 -> 3.3.1
Date: Sat, 13 Jun 2026 23:15:05 +0000
Message-ID: <531493.patch.038f1c02e07b@nixpkgs.nixlore.dev>
In-Reply-To: <531493@nixpkgs.nixlore.dev>
References: <531493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531493/commits/038f1c02e07b7ff14f3b173668a9a3876a7dc360
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcdemu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcdemu/package.nix b/pkgs/by-name/gc/gcdemu/package.nix
index 3cd67894358e..86632141ea17 100644
--- a/pkgs/by-name/gc/gcdemu/package.nix
+++ b/pkgs/by-name/gc/gcdemu/package.nix
@@ -16,11 +16,11 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gcdemu";
-  version = "3.3.0";
+  version = "3.3.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/cdemu/gcdemu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-C9d4Rv47kQhs2kbTCwAUcdm+dcljA8IVkwhLJHJpUS0=";
+    hash = "sha256-zBRZxbT+J85pMTYaTRxrV3ua61m6KYU6aStpeghYdvY=";
   };
 
   nativeBuildInputs = [
