From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.paddle2onnx: 2.0.1 -> 2.1.0
Date: Thu, 28 May 2026 06:11:59 +0000
Message-ID: <525117.patch.fc48f1f5119a@nixpkgs.nixlore.dev>
In-Reply-To: <525117@nixpkgs.nixlore.dev>
References: <525117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525117/commits/fc48f1f5119adedc1d58b6a085b5cf4dc88ddc1a
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddle2onnx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paddle2onnx/default.nix b/pkgs/development/python-modules/paddle2onnx/default.nix
index aef01f24f505..a0956ec71419 100644
--- a/pkgs/development/python-modules/paddle2onnx/default.nix
+++ b/pkgs/development/python-modules/paddle2onnx/default.nix
@@ -13,7 +13,7 @@ let
 in
 buildPythonPackage (finallAttrs: {
   pname = "paddle2onnx";
-  version = "2.0.1";
+  version = "2.1.0";
 
   src = fetchPypi {
     inherit (finallAttrs) pname version;
@@ -22,7 +22,7 @@ buildPythonPackage (finallAttrs: {
     python = pyShortVersion;
     abi = pyShortVersion;
     platform = "manylinux_2_24_x86_64.manylinux_2_28_x86_64";
-    hash = "sha256-RCD6iTvzhGrFjW02lasTwQoM+Xa68Q5b6Ito3KvqdHg=";
+    hash = "sha256-f+8D1sQLvl4uvG6JWyW4hgrNKIA2ARlYhOj/7F/6EQk=";
   };
 
   format = "wheel";
