From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awkward-cpp: 57 -> 58
Date: Sat, 14 Nov 2026 22:13:30 +0000
Message-ID: <588376.patch.5417f4dd27e2@nixpkgs.nixlore.dev>
In-Reply-To: <588376@nixpkgs.nixlore.dev>
References: <588376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588376/commits/5417f4dd27e2e86684a5bf2ce2d2d9c44694c6a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awkward-cpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awkward-cpp/default.nix b/pkgs/development/python-modules/awkward-cpp/default.nix
index 637ec42f2898..04c61f5ab182 100644
--- a/pkgs/development/python-modules/awkward-cpp/default.nix
+++ b/pkgs/development/python-modules/awkward-cpp/default.nix
@@ -17,13 +17,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "awkward-cpp";
-  version = "57";
+  version = "58";
   pyproject = true;
 
   src = fetchPypi {
     pname = "awkward_cpp";
     inherit (finalAttrs) version;
-    hash = "sha256-3y//WE1yuZQttutwD6JP6Ji8ZeNp7svNNbz4EmmqQdI=";
+    hash = "sha256-A9zzZJfAHNT97ufcbUchrjQq2KkOMqPf0s8MqMF4Hh8=";
   };
 
   build-system = [
