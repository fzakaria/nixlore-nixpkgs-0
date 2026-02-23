From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpuid: 20250513 -> 20260220
Date: Mon, 23 Feb 2026 00:45:25 +0000
Message-ID: <493180.patch.d612562569a1@nixpkgs.nixlore.dev>
In-Reply-To: <493180@nixpkgs.nixlore.dev>
References: <493180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493180/commits/d612562569a1afa11d4e00f1da85f30ce5cf818e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpuid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpuid/package.nix b/pkgs/by-name/cp/cpuid/package.nix
index e0043267b2b2..9156bdd4d577 100644
--- a/pkgs/by-name/cp/cpuid/package.nix
+++ b/pkgs/by-name/cp/cpuid/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cpuid";
-  version = "20250513";
+  version = "20260220";
 
   src = fetchurl {
     url = "http://etallen.com/cpuid/cpuid-${finalAttrs.version}.src.tar.gz";
-    sha256 = "sha256-b0dKIrWEhIjkVLAaMduA65WNVWdLUzlTP8DmrreTYms=";
+    sha256 = "sha256-52IP11rlkRcfEQxJuZo5EokzoMqtAjto1KOEub4Lj/s=";
   };
 
   # For pod2man during the build process.
