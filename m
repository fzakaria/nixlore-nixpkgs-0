From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-jupyter: 0.26.1 -> 0.26.3
Date: Fri, 17 Apr 2026 06:27:24 +0000
Message-ID: <510791.patch.1fc859a044d4@nixpkgs.nixlore.dev>
In-Reply-To: <510791@nixpkgs.nixlore.dev>
References: <510791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510791/commits/1fc859a044d4b4d32b71fff9cd884dae837666ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-jupyter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-jupyter/default.nix b/pkgs/development/python-modules/mkdocs-jupyter/default.nix
index 8b97384dcab5..28d39233678c 100644
--- a/pkgs/development/python-modules/mkdocs-jupyter/default.nix
+++ b/pkgs/development/python-modules/mkdocs-jupyter/default.nix
@@ -16,13 +16,13 @@
 
 buildPythonPackage rec {
   pname = "mkdocs-jupyter";
-  version = "0.26.1";
+  version = "0.26.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "mkdocs_jupyter";
     inherit version;
-    hash = "sha256-fIDA05U96R5bQKDTIJIzeVyPgAJDqymOTsOOBQTtpjA=";
+    hash = "sha256-4ei9SKG5ZULoTjAo4wZhErrHuU2Vq2n4uRMFyEADyiY=";
   };
 
   pythonRelaxDeps = [
