From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paddlex: 3.3.13 -> 3.4.2
Date: Sat, 13 Dec 2025 03:31:41 +0000
Message-ID: <470342.patch.da9f51c4a5fb@nixpkgs.nixlore.dev>
In-Reply-To: <470342@nixpkgs.nixlore.dev>
References: <470342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470342/commits/da9f51c4a5fb5207c06cf9e4a264dbd72650c4cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddlex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paddlex/default.nix b/pkgs/development/python-modules/paddlex/default.nix
index 94ec2bdc687f..ae65f84be562 100644
--- a/pkgs/development/python-modules/paddlex/default.nix
+++ b/pkgs/development/python-modules/paddlex/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "paddlex";
-  version = "3.3.13";
+  version = "3.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PaddlePaddle";
     repo = "PaddleX";
     tag = "v${version}";
-    hash = "sha256-ZihftxrU2Ydo8S6CWum0l6xHxeyl6X4urHtV8zo3vpg=";
+    hash = "sha256-fh7YLx8aPYC9zM0rthOqA+z2eHGfUi3RTsuF2Qh3a+Q=";
   };
 
   build-system = [ setuptools ];
