From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/27] python3Packages.vizaio: 0.7.0 -> 0.7.1
Date: Mon, 23 Nov 2026 23:07:36 +0000
Message-ID: <592317.patch.fa28955cb758@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/fa28955cb7583ace1ddf4001eb4a2bcf7ce4d68f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/raman325/vizaio/releases/tag/v0.7.1
---
 pkgs/development/python-modules/vizaio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vizaio/default.nix b/pkgs/development/python-modules/vizaio/default.nix
index 730f8eb22e9a..d9e29559cdbc 100644
--- a/pkgs/development/python-modules/vizaio/default.nix
+++ b/pkgs/development/python-modules/vizaio/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vizaio";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "raman325";
     repo = "vizaio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sExJiGM6gdeDE8qYJXsQ1Mnzx+/Iw6Iav2lSoctGlHE=";
+    hash = "sha256-HTOryRtI8vch8uoa7rX2/HcmQCWcmkFjKr17vaWEeGw=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
