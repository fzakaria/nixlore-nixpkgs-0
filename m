From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysilero-vad: 2.1.0 -> 2.1.1
Date: Mon, 21 Jul 2025 17:28:19 +0000
Message-ID: <427206.patch.ae9c80a004ab@nixpkgs.nixlore.dev>
In-Reply-To: <427206@nixpkgs.nixlore.dev>
References: <427206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427206/commits/ae9c80a004ab7a6df82c56995ff06839ab6951df
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhasspy/pysilero-vad/blob/v2.1.1/CHANGELOG.md
---
 pkgs/development/python-modules/pysilero-vad/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysilero-vad/default.nix b/pkgs/development/python-modules/pysilero-vad/default.nix
index 98e2fa1b8a37..63cbc36ca3d0 100644
--- a/pkgs/development/python-modules/pysilero-vad/default.nix
+++ b/pkgs/development/python-modules/pysilero-vad/default.nix
@@ -17,20 +17,18 @@
 
 buildPythonPackage rec {
   pname = "pysilero-vad";
-  version = "2.1.0";
+  version = "2.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "pysilero-vad";
     tag = "v${version}";
-    hash = "sha256-h49AD3ICh0NYyh2EDogynQ0qgkKCAQTVKS9rbXbrqPE=";
+    hash = "sha256-zxvYvPnL99yIVHrzbRbKmTazzlefOS+s2TAWLweRSYE=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [ "numpy" ];
-
   dependencies = [
     numpy
     onnxruntime
