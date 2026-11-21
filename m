From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boto3-stubs: 1.44.7 -> 1.44.9
Date: Sat, 21 Nov 2026 16:24:54 +0000
Message-ID: <591375.patch.951276509db0@nixpkgs.nixlore.dev>
In-Reply-To: <591375@nixpkgs.nixlore.dev>
References: <591375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591375/commits/951276509db022dd26c10920e99e411256ad8aca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index d233905e232b..e3516c654832 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.7";
+  version = "1.44.9";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-pNVjbt9HruPj65JUKSvLjdoPNdgi8MXWGYf6iLT4Z7E=";
+    hash = "sha256-huqeRjvFsfuiuUOIgdPhoPqLAiPA53VABIVp3jOwHoA=";
   };
 
   build-system = [ setuptools ];
