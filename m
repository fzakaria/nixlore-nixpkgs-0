From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.compliance-trestle: 5.0.0 -> 5.2.0
Date: Sat, 21 Mar 2026 07:30:27 +0000
Message-ID: <501869.patch.13e9250f3f9b@nixpkgs.nixlore.dev>
In-Reply-To: <501869@nixpkgs.nixlore.dev>
References: <501869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501869/commits/13e9250f3f9b2194665b96efc1e83cbd54d5e76a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/compliance-trestle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/compliance-trestle/default.nix b/pkgs/development/python-modules/compliance-trestle/default.nix
index 481721353565..04034d8cabac 100644
--- a/pkgs/development/python-modules/compliance-trestle/default.nix
+++ b/pkgs/development/python-modules/compliance-trestle/default.nix
@@ -34,7 +34,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "compliance-trestle";
-  version = "5.0.0";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
     repo = "compliance-trestle";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-8ObzK0P1syPw7L6m0LfCs507jruazxRNNwob5CzS6Zw=";
+    hash = "sha256-g/g2b5vpsbpy+tYULncRUA8Bx+MWoqSVcnfOhrJfEKY=";
   };
 
   postPatch = ''
