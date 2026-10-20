From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boringssl: 0.20260929.0 -> 0.20261020.0
Date: Tue, 20 Oct 2026 19:21:15 +0000
Message-ID: <576517.patch.d1b3c28cd9e1@nixpkgs.nixlore.dev>
In-Reply-To: <576517@nixpkgs.nixlore.dev>
References: <576517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576517/commits/d1b3c28cd9e1499ec9dd615e5e6b69680fa8dba4
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google/boringssl/compare/0.20260929.0...0.20261020.0

Includes blocking of compromised intermediate certificates.

(cherry picked from commit 1c17f6e5f086bf6b259e7a28f68657ed8548a25a)
---
 pkgs/by-name/bo/boringssl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
index 907b1663a9d4..60991e04bfaa 100644
--- a/pkgs/by-name/bo/boringssl/package.nix
+++ b/pkgs/by-name/bo/boringssl/package.nix
@@ -13,12 +13,12 @@
 # reference: https://boringssl.googlesource.com/boringssl/+/refs/tags/0.20250818.0/BUILDING.md
 stdenv.mkDerivation (finalAttrs: {
   pname = "boringssl";
-  version = "0.20260929.0";
+  version = "0.20261020.0";
 
   src = fetchgit {
     url = "https://boringssl.googlesource.com/boringssl";
     tag = finalAttrs.version;
-    hash = "sha256-ccqhnaYFSLp0dkv8PpdFvz+lzV0X9nL23O3rj5RRA0c=";
+    hash = "sha256-PKIXmxdr8DtYuz54vxxrSNy3qNYakFoGByoTTAHCB08=";
   };
 
   nativeBuildInputs = [
