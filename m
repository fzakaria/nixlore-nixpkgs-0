From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynitrokey: 0.15.0 -> 0.15.1
Date: Thu, 10 Dec 2026 19:26:17 +0000
Message-ID: <600464.patch.8ecadd4b760a@nixpkgs.nixlore.dev>
In-Reply-To: <600464@nixpkgs.nixlore.dev>
References: <600464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600464/commits/8ecadd4b760ad655895abbb2cb020e7779754794
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b979406cd1221468f1ccb4e5e8822fb234ca6f3a)
---
 pkgs/development/python-modules/pynitrokey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
index f307985aad2e..2ba1d0a236d1 100644
--- a/pkgs/development/python-modules/pynitrokey/default.nix
+++ b/pkgs/development/python-modules/pynitrokey/default.nix
@@ -25,7 +25,7 @@
 
 let
   pname = "pynitrokey";
-  version = "0.15.0";
+  version = "0.15.1";
   mainProgram = "nitropy";
 in
 
@@ -35,7 +35,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mjglOjjCLPZGBkBqpfcbSsxbrniwf81OEKFYWed5EWI=";
+    hash = "sha256-AFzpLi0LkUgb2jbyBXFgVu7atUkKLPtld+GesepVWPc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
