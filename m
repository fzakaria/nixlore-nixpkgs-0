From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-docker: 3.2.5 -> 3.2.6
Date: Mon, 19 Oct 2026 02:51:27 +0000
Message-ID: <575827.patch.a2a1a36a4dec@nixpkgs.nixlore.dev>
In-Reply-To: <575827@nixpkgs.nixlore.dev>
References: <575827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575827/commits/a2a1a36a4dec94a73c3535cbed09b254cd4fd159
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-docker/default.nix b/pkgs/development/python-modules/pytest-docker/default.nix
index 2d286cddaa5a..12ad96d39f9e 100644
--- a/pkgs/development/python-modules/pytest-docker/default.nix
+++ b/pkgs/development/python-modules/pytest-docker/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-docker";
-  version = "3.2.5";
+  version = "3.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "avast";
     repo = "pytest-docker";
     tag = "v${version}";
-    hash = "sha256-AkVLfCt2aQZrvSfa/5oXr95XUIR5mRqcMRz67kmuKKw=";
+    hash = "sha256-0yLXdyuN9jJdFh97S8giPTsZMBYaAcyc0slJ2cEXXRU=";
   };
 
   build-system = [ setuptools ];
