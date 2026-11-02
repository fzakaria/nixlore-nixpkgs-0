From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.brian2: 2.10.1 -> 2.11.0
Date: Mon, 02 Nov 2026 10:22:25 +0000
Message-ID: <582179.patch.499bee4c351c@nixpkgs.nixlore.dev>
In-Reply-To: <582179@nixpkgs.nixlore.dev>
References: <582179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582179/commits/499bee4c351c73d06dfb2a11c950ab7e547c8acb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brian2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
index 033afe488b06..4722f5a868d6 100644
--- a/pkgs/development/python-modules/brian2/default.nix
+++ b/pkgs/development/python-modules/brian2/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "brian2";
-  version = "2.10.1";
+  version = "2.11.0";
   pyproject = true;
 
   # https://github.com/python/cpython/issues/117692
@@ -26,7 +26,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wdIdewkhkjYkGddvyHH+q5/wuz0A6SZdjNQIbMLhG08=";
+    hash = "sha256-V0Ps/O0ABdAcFDUD3+V+qPgaQx1sPksUm6Y0VO4cUS4=";
   };
 
   patches = [
