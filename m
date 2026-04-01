From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.karton-dashboard: 1.6.0 -> 1.7.0
Date: Wed, 01 Apr 2026 11:24:24 +0000
Message-ID: <505667.patch.b64cdaf13fff@nixpkgs.nixlore.dev>
In-Reply-To: <505667@nixpkgs.nixlore.dev>
References: <505667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505667/commits/b64cdaf13fff331b2c1f3a059787970aad2c46eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/karton-dashboard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/karton-dashboard/default.nix b/pkgs/development/python-modules/karton-dashboard/default.nix
index 2b7b7937f7ce..2aa27525f45b 100644
--- a/pkgs/development/python-modules/karton-dashboard/default.nix
+++ b/pkgs/development/python-modules/karton-dashboard/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "karton-dashboard";
-  version = "1.6.0";
+  version = "1.7.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "karton-dashboard";
     tag = "v${version}";
-    hash = "sha256-VzBC7IATF8QBtTXMv4vmorAzBlImEsayjenQ2Uz5jIo=";
+    hash = "sha256-DYfL//i1gJ0ci7jVPtrMKC8j+i5/L8rvmbs8zz6Eq2M=";
   };
 
   pythonRelaxDeps = [
