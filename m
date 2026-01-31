From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnxmltools: 1.14.0 -> 1.16.0
Date: Sat, 31 Jan 2026 03:13:22 +0000
Message-ID: <485544.patch.d67fbf9536f3@nixpkgs.nixlore.dev>
In-Reply-To: <485544@nixpkgs.nixlore.dev>
References: <485544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485544/commits/d67fbf9536f31587546f9d09e1f894f1a0ec7a53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onnxmltools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onnxmltools/default.nix b/pkgs/development/python-modules/onnxmltools/default.nix
index 97989b997c5d..c6b14a648a09 100644
--- a/pkgs/development/python-modules/onnxmltools/default.nix
+++ b/pkgs/development/python-modules/onnxmltools/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "onnxmltools";
-  version = "1.14.0";
+  version = "1.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "onnx";
     repo = "onnxmltools";
     tag = version;
-    hash = "sha256-CcZlGLX8/ANHnhoOv5s/ybBN74gRH/8eLYJ6q/BJo/4=";
+    hash = "sha256-2cAxk/Qvu39N/IaIofuTFMciKyxVv3kwsnH4xpGrkIg=";
   };
 
   build-system = [
