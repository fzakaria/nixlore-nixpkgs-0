From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pythonqwt: 0.16.3 -> 0.17.1
Date: Tue, 03 Nov 2026 16:44:49 +0000
Message-ID: <582746.patch.2b963dc25ca6@nixpkgs.nixlore.dev>
In-Reply-To: <582746@nixpkgs.nixlore.dev>
References: <582746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582746/commits/2b963dc25ca66b2e4d244ffcb98cfb1de6708a72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pythonqwt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pythonqwt/default.nix b/pkgs/development/python-modules/pythonqwt/default.nix
index fb075564a717..0ab6d30d4459 100644
--- a/pkgs/development/python-modules/pythonqwt/default.nix
+++ b/pkgs/development/python-modules/pythonqwt/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pythonqwt";
-  version = "0.16.3";
+  version = "0.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PlotPyStack";
     repo = "PythonQwt";
     tag = "v${version}";
-    hash = "sha256-uCCbKlyqeXUcmFYz/0b/+vpL7vivO8qn0L2PHgfN1H8=";
+    hash = "sha256-scCXxb3u5q8DYLWqqQyi6+6SytNqYXAGG/lx4ZCx0gk=";
   };
 
   build-system = [
