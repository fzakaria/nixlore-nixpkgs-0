From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.comfy-kitchen: 0.2.30 -> 0.2.31
Date: Fri, 14 Aug 2026 12:11:55 +0000
Message-ID: <552634.patch.b9c2c5c1da32@nixpkgs.nixlore.dev>
In-Reply-To: <552634@nixpkgs.nixlore.dev>
References: <552634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552634/commits/b9c2c5c1da32c8c32fb119f6431ca1ab8bc9e9b9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Comfy-Org/comfy-kitchen/compare/v0.2.30...v0.2.31
---
 pkgs/development/python-modules/comfy-kitchen/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfy-kitchen/default.nix b/pkgs/development/python-modules/comfy-kitchen/default.nix
index 4c90d1f39877..dbf5ab8991ec 100644
--- a/pkgs/development/python-modules/comfy-kitchen/default.nix
+++ b/pkgs/development/python-modules/comfy-kitchen/default.nix
@@ -17,14 +17,15 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "comfy-kitchen";
-  version = "0.2.30";
+  version = "0.2.31";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Comfy-Org";
     repo = "comfy-kitchen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n4U7AQQgDtEM5QBTia9V2WSP+CEnpG/Z+tp7I+YyCYA=";
+    fetchSubmodules = true;
+    hash = "sha256-apa7N9Y0bt4fpbMTP0qRUC0QnMuJvoxoCOeWONWCExo=";
   };
 
   buildInputs = lib.optionals cudaSupport (
