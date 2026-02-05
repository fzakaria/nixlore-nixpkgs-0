From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] phpstan: 2.3.7 -> 2.4.0
Date: Thu, 05 Feb 2026 16:52:57 +0000
Message-ID: <487343.patch.8eb2da0bcc92@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/8eb2da0bcc9293b09124e45cb2997b31b18ff6b2
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpstan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
index 325b1fdd8f73..c6ebf7e982e9 100644
--- a/pkgs/by-name/ph/phpstan/package.nix
+++ b/pkgs/by-name/ph/phpstan/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "phpstan";
-  version = "2.3.7";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "phpstan";
     repo = "phpstan";
     tag = finalAttrs.version;
-    hash = "sha256-M712uI008BoZda2hs7nUzk8ux68U5cdBY1d1Oz6g2C4=";
+    hash = "sha256-MRISqcvv5/dG24lDMUd/9NiCsb68MFIACi40u8uwjaM=";
   };
 
   nativeBuildInputs = [
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "phpstan";
       repo = "turbo-ext";
       tag = finalAttrs.version;
-      hash = "sha256-tYVPcCJU1a+0ZpYT7HWRtXWTnKn5msEr7Tbky33HGfE=";
+      hash = "sha256-/Y8C2fvUXkwiFTNgnVwKeoduJYgaLtAgn9E+eW8j+Qc=";
     };
 
     turbo = php.buildPecl {
