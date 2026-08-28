From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nbxmpp: 7.3.0 -> 7.4.0
Date: Fri, 28 Aug 2026 23:42:30 +0000
Message-ID: <557553.patch.626c8ab1afb8@nixpkgs.nixlore.dev>
In-Reply-To: <557553@nixpkgs.nixlore.dev>
References: <557553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557553/commits/626c8ab1afb86c27c00767788f73acf569fd7e02
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbxmpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbxmpp/default.nix b/pkgs/development/python-modules/nbxmpp/default.nix
index bdb62ba19ef9..ec60e05663e7 100644
--- a/pkgs/development/python-modules/nbxmpp/default.nix
+++ b/pkgs/development/python-modules/nbxmpp/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nbxmpp";
-  version = "7.3.0";
+  version = "7.4.0";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "gajim";
     repo = "python-nbxmpp";
     tag = finalAttrs.version;
-    hash = "sha256-UsWCZ5g7LJImqc32kBfyLaGrT3DKsl8/muWUbPufmXs=";
+    hash = "sha256-Xg2RFEUbvshVDjWftnAx4nbOor1q8naeG2vvukDFwHY=";
   };
 
   nativeBuildInputs = [
