From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optimum-onnx: 0.0.2 -> 0.0.3
Date: Sat, 13 Dec 2025 13:06:16 +0000
Message-ID: <470430.patch.a9c349e93414@nixpkgs.nixlore.dev>
In-Reply-To: <470430@nixpkgs.nixlore.dev>
References: <470430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470430/commits/a9c349e93414ed7706b8ed6b8f197e14efbf6e6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optimum-onnx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/optimum-onnx/default.nix b/pkgs/development/python-modules/optimum-onnx/default.nix
index f596ed96e0c2..bfe9f27c387b 100644
--- a/pkgs/development/python-modules/optimum-onnx/default.nix
+++ b/pkgs/development/python-modules/optimum-onnx/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "optimum-onnx";
-  version = "0.0.2";
+  version = "0.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "optimum-onnx";
     tag = "v${version}";
-    hash = "sha256-wT3yqS64LMuq76Yxs6V6nHfD8vgSfPoJm3hbW7E2zpk=";
+    hash = "sha256-IFXtKkJwmrcdjfXE2YccbRylU723fTG70Z6c9fIL5mE=";
   };
 
   build-system = [
