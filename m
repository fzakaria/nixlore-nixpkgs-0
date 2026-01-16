From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nbdime: 4.0.2 -> 4.0.3
Date: Fri, 16 Jan 2026 19:02:06 +0000
Message-ID: <480786.patch.9b44cc573e30@nixpkgs.nixlore.dev>
In-Reply-To: <480786@nixpkgs.nixlore.dev>
References: <480786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480786/commits/9b44cc573e309de6120d772cd42ad52c672fe46c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbdime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
index aa3fd2008932..c43652d4d1fa 100644
--- a/pkgs/development/python-modules/nbdime/default.nix
+++ b/pkgs/development/python-modules/nbdime/default.nix
@@ -29,12 +29,12 @@
 
 buildPythonPackage rec {
   pname = "nbdime";
-  version = "4.0.2";
+  version = "4.0.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2Cefj0sjbAslOyDWDEgxu2eEPtjb1uCfI06wEdNvG/I=";
+    hash = "sha256-YqtQp1goJSPEUBFEufMUIh27rtBAPBL9cPak/MUy7CQ=";
   };
 
   build-system = [
