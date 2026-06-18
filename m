From: "Jade Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.imbalanced-learn: 0.14.1->0.14.2
Date: Thu, 18 Jun 2026 20:24:31 +0000
Message-ID: <533094.patch.80693852ef8a@nixpkgs.nixlore.dev>
In-Reply-To: <533094@nixpkgs.nixlore.dev>
References: <533094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533094/commits/80693852ef8af4a0ac4de6ace89ee252b7c1b70d
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imbalanced-learn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
index 65d8e16aec29..f4e92b53fada 100644
--- a/pkgs/development/python-modules/imbalanced-learn/default.nix
+++ b/pkgs/development/python-modules/imbalanced-learn/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "imbalanced-learn";
-  version = "0.14.1";
+  version = "0.14.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-learn-contrib";
     repo = "imbalanced-learn";
     tag = version;
-    hash = "sha256-nY8Hn+EsKOXqAQV9TtuZaQY+XnxNNzIaHYM2n0gD5rY=";
+    hash = "sha256-uWln6+r9QsGnH4I4JQm2/y80zTQkAflVPlIN9KQNzy0=";
   };
 
   build-system = [
