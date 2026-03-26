From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] gren: 0.6.3 -> 0.6.5
Date: Thu, 26 Mar 2026 13:39:06 +0000
Message-ID: <503745.patch.f0f6a150a573@nixpkgs.nixlore.dev>
In-Reply-To: <503745@nixpkgs.nixlore.dev>
References: <503745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503745/commits/f0f6a150a57389c527357485633d278704a81770
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89910b483d8d0d8d97b892a68297c395962ed638)
---
 pkgs/by-name/gr/gren/generated-backend-package.nix | 11 +++++++----
 pkgs/by-name/gr/gren/package.nix                   |  4 ++--
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gr/gren/generated-backend-package.nix b/pkgs/by-name/gr/gren/generated-backend-package.nix
index beb2637e5390..6ff48bab9b53 100644
--- a/pkgs/by-name/gr/gren/generated-backend-package.nix
+++ b/pkgs/by-name/gr/gren/generated-backend-package.nix
@@ -29,11 +29,11 @@
 }:
 mkDerivation {
   pname = "gren";
-  version = "0.6.3";
+  version = "0.6.5";
   src = fetchgit {
     url = "https://github.com/gren-lang/compiler.git";
-    sha256 = "0p93wamff539pb242lib2wyfr6alqz96rpyh9xb0a61ix0j3miiz";
-    rev = "54277a25d47b5c20816550ff6deab89026797526";
+    sha256 = "1865x63y0kcp2ax49333i5512vwh845iiyq3b30jm31pr113csvr";
+    rev = "ba2a2153b78086d75fe01ba45bdd630d6f5fc2fc";
     fetchSubmodules = true;
   };
   isLibrary = false;
@@ -72,7 +72,10 @@ mkDerivation {
   testHaskellDepends = [
     base
     bytestring
+    containers
     hspec
+    prettyprinter
+    text
     utf8-string
   ];
   testToolDepends = [ hspec-discover ];
@@ -80,6 +83,6 @@ mkDerivation {
   jailbreak = true;
   homepage = "https://gren-lang.org";
   description = "The `gren` command line interface";
-  license = lib.licenses.bsd3;
+  license = lib.licensesSpdx."BSD-3-Clause";
   mainProgram = "gren";
 }
diff --git a/pkgs/by-name/gr/gren/package.nix b/pkgs/by-name/gr/gren/package.nix
index d7e41e12eab3..0dad75a2d970 100644
--- a/pkgs/by-name/gr/gren/package.nix
+++ b/pkgs/by-name/gr/gren/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gren";
-  version = "0.6.3";
+  version = "0.6.5";
 
   src = fetchFromGitHub {
     owner = "gren-lang";
     repo = "compiler";
     tag = finalAttrs.version;
-    hash = "sha256-P8Y6JOgxGAVWT9DfbNLHVJnsPBcrUkHEumkU56riI10=";
+    hash = "sha256-eWs2Qsg3jCrBWAP7GAtBkG8RSoljjES6EpdN4IfpxaA=";
   };
 
   buildInputs = [ nodejs ];
