From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycardano: 0.14.0 -> 0.16.0
Date: Tue, 14 Oct 2025 17:15:17 +0000
Message-ID: <452005.patch.ecd0f5624cb2@nixpkgs.nixlore.dev>
In-Reply-To: <452005@nixpkgs.nixlore.dev>
References: <452005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452005/commits/ecd0f5624cb22b80562ee515b0292b445a8f6586
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycardano/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycardano/default.nix b/pkgs/development/python-modules/pycardano/default.nix
index ee716184f4ce..a1cb52efd7c0 100644
--- a/pkgs/development/python-modules/pycardano/default.nix
+++ b/pkgs/development/python-modules/pycardano/default.nix
@@ -38,14 +38,14 @@ let
 in
 buildPythonPackage rec {
   pname = "pycardano";
-  version = "0.14.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-Cardano";
     repo = "pycardano";
     tag = "v${version}";
-    hash = "sha256-W5N254tND7mI0oR82YhMFWn4zVVs3ygYOqXOBMO3sXY=";
+    hash = "sha256-L2os608HozCH/5uo4tiqEm+JY3lRIEfAPrBvrAhWrfI=";
   };
 
   build-system = [
