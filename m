From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucto: 0.36 -> 0.37
Date: Sat, 29 Aug 2026 00:07:23 +0000
Message-ID: <557556.patch.e738eeebbf80@nixpkgs.nixlore.dev>
In-Reply-To: <557556@nixpkgs.nixlore.dev>
References: <557556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557556/commits/e738eeebbf8033da5585ec650a8adf4c4353917f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/ucto/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uc/ucto/package.nix b/pkgs/by-name/uc/ucto/package.nix
index 1a1934e5fd99..f095ca1ca7ff 100644
--- a/pkgs/by-name/uc/ucto/package.nix
+++ b/pkgs/by-name/uc/ucto/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ucto";
-  version = "0.36";
+  version = "0.37";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "ucto";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sq1AslcpoG5gY40DiSMtphp7gXGYRuX1QrQYVGuM/+4=";
+    hash = "sha256-KIhZdSPmgRmyo4Lze51qR2sBF9NQzQ8zZrx7HwX/T00=";
   };
 
   nativeBuildInputs = [
