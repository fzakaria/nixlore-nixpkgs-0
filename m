From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] fwts: 26.07.00 -> 26.11.00
Date: Sun, 06 Dec 2026 17:28:21 +0000
Message-ID: <598381.patch.11e2b8550ecd@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/11e2b8550ecdffeb8b186206e44ff40c8d849889
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fwts/fwts/compare/V26.07.00...V26.11.00
---
 pkgs/by-name/fw/fwts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fw/fwts/package.nix b/pkgs/by-name/fw/fwts/package.nix
index b43172691af1..65c19f8f7a2c 100644
--- a/pkgs/by-name/fw/fwts/package.nix
+++ b/pkgs/by-name/fw/fwts/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwts";
-  version = "26.07.00";
+  version = "26.11.00";
 
   src = fetchFromGitHub {
     owner = "fwts";
     repo = "fwts";
     rev = "V${finalAttrs.version}";
-    hash = "sha256-82rk3yOvQCBfq833xiD82QParDJi8voszMGp47UR0qk=";
+    hash = "sha256-akaPkzf9hPDdYERbcuBNTofXQ/vJ+aPbJ6c5x4A3ejc=";
   };
 
   nativeBuildInputs = [
