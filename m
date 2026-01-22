From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ppft: 1.7.7 -> 1.7.8
Date: Thu, 22 Jan 2026 13:42:43 +0000
Message-ID: <482683.patch.515f3d356ee3@nixpkgs.nixlore.dev>
In-Reply-To: <482683@nixpkgs.nixlore.dev>
References: <482683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482683/commits/515f3d356ee3e116423a13fefe7d709e3061f259
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ppft/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ppft/default.nix b/pkgs/development/python-modules/ppft/default.nix
index 99a4a9521a61..42b741fa7d56 100644
--- a/pkgs/development/python-modules/ppft/default.nix
+++ b/pkgs/development/python-modules/ppft/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "ppft";
-  version = "1.7.7";
+  version = "1.7.8";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8/d0SM/iTCuNIpa22HMigLJQQaPz4fVRhWxkUdPgG5Y=";
+    hash = "sha256-X2ltTzl66bCvObH6/7MZV8Ud+8WjgVhWRy1PTocpN+4=";
   };
 
   propagatedBuildInputs = [ six ];
