From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gliner: 0.2.22 -> 0.2.24
Date: Thu, 27 Nov 2025 15:11:22 +0000
Message-ID: <465638.patch.dfe622c785f4@nixpkgs.nixlore.dev>
In-Reply-To: <465638@nixpkgs.nixlore.dev>
References: <465638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465638/commits/dfe622c785f4f8802c536b2a5716f5775b06ec13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gliner/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gliner/default.nix b/pkgs/development/python-modules/gliner/default.nix
index 743aa3d357d5..0beea9f23897 100644
--- a/pkgs/development/python-modules/gliner/default.nix
+++ b/pkgs/development/python-modules/gliner/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "gliner";
-  version = "0.2.22";
+  version = "0.2.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "urchade";
     repo = "GLiNER";
     tag = "v${version}";
-    hash = "sha256-UyqKn4cvrLUtSnfZoivgj7tw/mH/c8kmFwRQFrTIwhU=";
+    hash = "sha256-6kSt+c2UT0rvJDFHzRPTDffBG9X/2Mxs7RSZVgWG7jo=";
   };
 
   build-system = [
