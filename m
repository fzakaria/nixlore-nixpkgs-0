From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.segyio: 1.9.15 -> 1.9.16
Date: Thu, 05 Feb 2026 16:52:21 +0000
Message-ID: <487343.patch.1085b0135390@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/1085b0135390ca5b15e81309b395081c02a8b256
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/segyio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
index 81c243cb6cdc..881baf7e7c74 100644
--- a/pkgs/development/python-modules/segyio/default.nix
+++ b/pkgs/development/python-modules/segyio/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "segyio";
-  version = "1.9.15";
+  version = "1.9.16";
   pyproject = false; # Built with cmake
 
   postPatch = ''
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "equinor";
     repo = "segyio";
     tag = "v${version}";
-    hash = "sha256-1qbpbJcyxgm//E+ehcij655lDoqGDbxyEVaBiso0P2c=";
+    hash = "sha256-sIiyiwS6MF8QEMvNfu5Lh9GqR3elHzKdXImNkacx7vY=";
   };
 
   nativeBuildInputs = [
