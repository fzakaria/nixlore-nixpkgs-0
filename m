From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mypermobil: 0.1.8 -> 0.1.9
Date: Fri, 15 May 2026 00:31:14 +0000
Message-ID: <520279.patch.60d162c2e482@nixpkgs.nixlore.dev>
In-Reply-To: <520279@nixpkgs.nixlore.dev>
References: <520279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520279/commits/60d162c2e4827b1b0ff38a37cf581806c3ddcc0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypermobil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypermobil/default.nix b/pkgs/development/python-modules/mypermobil/default.nix
index 616af8a8c06b..ebf5a3bbb0ca 100644
--- a/pkgs/development/python-modules/mypermobil/default.nix
+++ b/pkgs/development/python-modules/mypermobil/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "mypermobil";
-  version = "0.1.8";
+  version = "0.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Permobil-Software";
     repo = "mypermobil";
     tag = "v${version}";
-    hash = "sha256-linnaRyA45EzqeSeNmvIE5gXkHA2F504U1++QBeRa90=";
+    hash = "sha256-u/A+UcDXQvqwAaUkVVpj/w5BJn5Oocb5IAzTU0dIuyQ=";
   };
 
   build-system = [ setuptools ];
