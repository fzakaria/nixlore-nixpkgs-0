From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytask: 0.6.0 -> 0.7.0
Date: Thu, 26 Nov 2026 08:08:12 +0000
Message-ID: <593484.patch.d6095568226e@nixpkgs.nixlore.dev>
In-Reply-To: <593484@nixpkgs.nixlore.dev>
References: <593484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593484/commits/d6095568226e70b3f6f71a00ddf89a96a8d3a977
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytask/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
index f1a72885331a..1dbbacdddf8b 100644
--- a/pkgs/development/python-modules/pytask/default.nix
+++ b/pkgs/development/python-modules/pytask/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "pytask";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytask-dev";
     repo = "pytask";
     tag = "v${version}";
-    hash = "sha256-l7jQAUBb8iW5S8Am2cMCgqYcvtLq8UgEhrCNnSx9N1E=";
+    hash = "sha256-Cjd5UyRV1TTCUN9R5uxNtSLTuGLnskUVBOD3VCLHEms=";
   };
 
   build-system = [
