From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] picard: remove not really used anymore setupPyGlobalFlags
Date: Mon, 05 Oct 2026 12:58:19 +0000
Message-ID: <570508.patch.ce53e9748d7e@nixpkgs.nixlore.dev>
In-Reply-To: <570508@nixpkgs.nixlore.dev>
References: <570508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570508/commits/ce53e9748d7e1e97e3e5984d3c31d2dc60446fc9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index b1a88483fdec..cf600e474beb 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -89,12 +89,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "test/test_utils.py::HiddenFileTest::test_macos" # - FileNotFoundError: [Errno 2] No such file or directory: 'SetFile'
   ];
 
-  setupPyGlobalFlags = [
-    "build"
-    "--disable-autoupdate"
-    "--localedir=${placeholder "out"}/share/locale"
-  ];
-
   nativeCheckInputs = [
     pythonPackages.pytestCheckHook
     writableTmpDirAsHomeHook
