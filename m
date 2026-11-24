From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynitrokey: 0.14.1 -> 0.15.0
Date: Tue, 24 Nov 2026 13:09:43 +0000
Message-ID: <592561.patch.59a3c4efc512@nixpkgs.nixlore.dev>
In-Reply-To: <592561@nixpkgs.nixlore.dev>
References: <592561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592561/commits/59a3c4efc51241b602804da8f6a8638a8a7ab5a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynitrokey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
index 3d6be3b35411..f307985aad2e 100644
--- a/pkgs/development/python-modules/pynitrokey/default.nix
+++ b/pkgs/development/python-modules/pynitrokey/default.nix
@@ -25,7 +25,7 @@
 
 let
   pname = "pynitrokey";
-  version = "0.14.1";
+  version = "0.15.0";
   mainProgram = "nitropy";
 in
 
@@ -35,7 +35,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ZUleWvx+zRInAHf5j1gn1lLF37G/80122sG+vz6yc74=";
+    hash = "sha256-mjglOjjCLPZGBkBqpfcbSsxbrniwf81OEKFYWed5EWI=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
