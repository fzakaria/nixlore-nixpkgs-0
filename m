From: "Kiran Rubin" <xor@vavakado.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nqp: 2026.02 -> 2026.07
Date: Sun, 21 Jun 2026 13:44:56 +0000
Message-ID: <533924.patch.7dcca9078551@nixpkgs.nixlore.dev>
In-Reply-To: <533924@nixpkgs.nixlore.dev>
References: <533924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533924/commits/7dcca90785516cc01ca0bd0e9b22bf090dfbdf88
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/nqp.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/rakudo/nqp.nix b/pkgs/development/interpreters/rakudo/nqp.nix
index 0cb4d508e641..0698070342ba 100644
--- a/pkgs/development/interpreters/rakudo/nqp.nix
+++ b/pkgs/development/interpreters/rakudo/nqp.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nqp";
-  version = "2026.02";
+  version = "2026.07";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "nqp";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-zEnUbVLrWCkRq28L6LFc7ryEZS6tFMy8sGnVlDTwkj8=";
+    hash = "sha256-Uw6oOqMKf36iVANC0wjG75ry/L9iNNyvGu3+pOAM+z8=";
   };
 
   configureScript = "${lib.getExe perl} ./Configure.pl";
