From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rtf-tokenize: 1.0.0 -> 1.0.1
Date: Mon, 27 Apr 2026 00:47:48 +0000
Message-ID: <513831.patch.75e5de049ce2@nixpkgs.nixlore.dev>
In-Reply-To: <513831@nixpkgs.nixlore.dev>
References: <513831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513831/commits/75e5de049ce2759de599e1fd9a81bb2f6eead60f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rtf-tokenize/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rtf-tokenize/default.nix b/pkgs/development/python-modules/rtf-tokenize/default.nix
index f6701180dabc..4cca3d328a2c 100644
--- a/pkgs/development/python-modules/rtf-tokenize/default.nix
+++ b/pkgs/development/python-modules/rtf-tokenize/default.nix
@@ -13,14 +13,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "rtf-tokenize";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstenoproject";
     repo = "rtf_tokenize";
     tag = finalAttrs.version;
-    hash = "sha256-zwD2sRYTY1Kmm/Ag2hps9VRdUyQoi4zKtDPR+F52t9A=";
+    hash = "sha256-bM/DFl1mpHgeBItdyA5Tt+Eo9u82Gz+6qwft2h0bM94=";
   };
 
   build-system = [ setuptools ];
