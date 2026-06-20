From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-ccm15: 0.1.2 -> 1.0.0
Date: Sat, 20 Jun 2026 00:17:00 +0000
Message-ID: <533462.patch.74ddcac6fcbd@nixpkgs.nixlore.dev>
In-Reply-To: <533462@nixpkgs.nixlore.dev>
References: <533462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533462/commits/74ddcac6fcbdf9a372b06c310f8a8717b378aa5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-ccm15/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-ccm15/default.nix b/pkgs/development/python-modules/py-ccm15/default.nix
index d6371c1e012b..bcd2b73c1f20 100644
--- a/pkgs/development/python-modules/py-ccm15/default.nix
+++ b/pkgs/development/python-modules/py-ccm15/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "py-ccm15";
-  version = "0.1.2";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     # Therefore it should not be marked unstable
     # upstream issue: https://github.com/ocalvo/py-ccm15/issues/10
     tag = "v${version}";
-    hash = "sha256-QfitJzCFk0gnlcCvvKzuI4fS1lVm79q4xaDZFKKt458=";
+    hash = "sha256-8z8MY8Mjly1bSWWTx0Kd2lPppoJQNsZwMtnt4DPvy8Q=";
   };
 
   build-system = [ setuptools ];
