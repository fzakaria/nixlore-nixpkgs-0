From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkl-service: 2.6.1 -> 2.7.0dev2
Date: Thu, 28 Aug 2025 15:55:26 +0000
Message-ID: <437958.patch.f902496d7d0b@nixpkgs.nixlore.dev>
In-Reply-To: <437958@nixpkgs.nixlore.dev>
References: <437958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437958/commits/f902496d7d0ba713a536984a83251f1b22dad106
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkl-service/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkl-service/default.nix b/pkgs/development/python-modules/mkl-service/default.nix
index 792f0cfe9863..8f215b3ef908 100644
--- a/pkgs/development/python-modules/mkl-service/default.nix
+++ b/pkgs/development/python-modules/mkl-service/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "mkl-service";
-  version = "2.6.1";
+  version = "2.7.0dev2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "IntelPython";
     repo = "mkl-service";
     tag = version;
-    hash = "sha256-qiypoeCWUIghLmEYVOJaT4XUT7TNAJjWxnIq7HOZlkY=";
+    hash = "sha256-z+Fq4C4VQ8SnfOVjMYHY9KL9aEND7c+f7XMB099R0Oc=";
   };
 
   build-system = [
