From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.compliance-trestle: 3.11.0 -> 3.12.0
Date: Fri, 13 Mar 2026 00:43:26 +0000
Message-ID: <499423.patch.468f640de0b7@nixpkgs.nixlore.dev>
In-Reply-To: <499423@nixpkgs.nixlore.dev>
References: <499423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499423/commits/468f640de0b777b38d7aee667ed1f4b5d7da104d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/compliance-trestle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/compliance-trestle/default.nix b/pkgs/development/python-modules/compliance-trestle/default.nix
index 48c80b490f20..6dd8bd6f61fd 100644
--- a/pkgs/development/python-modules/compliance-trestle/default.nix
+++ b/pkgs/development/python-modules/compliance-trestle/default.nix
@@ -45,7 +45,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "compliance-trestle";
-  version = "3.11.0";
+  version = "3.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -54,7 +54,7 @@ buildPythonPackage (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # TODO: Try to fall back to fetchSubmodules at the next release
     # fetchSubmodules = true;
-    hash = "sha256-vhRD2NTt9F/7lgbmrjp5AWSUIs/iaqUAAAxs8T4Ap4A=";
+    hash = "sha256-4z+hJoykIwDRshtSyE94POy39cRNVqtT4L6KftNWG6w=";
   };
 
   postPatch = ''
