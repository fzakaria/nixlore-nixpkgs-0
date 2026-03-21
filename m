From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.optimum-onnx: remove superfluous optional-dependencies
Date: Sat, 21 Mar 2026 15:19:54 +0000
Message-ID: <501969.patch.2d1d7bfd728c@nixpkgs.nixlore.dev>
In-Reply-To: <501969@nixpkgs.nixlore.dev>
References: <501969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501969/commits/2d1d7bfd728cfba217a9d0b2c83bd5bf607a3675
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optimum-onnx/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/optimum-onnx/default.nix b/pkgs/development/python-modules/optimum-onnx/default.nix
index 02e65623a6b9..6da7b47d7dcd 100644
--- a/pkgs/development/python-modules/optimum-onnx/default.nix
+++ b/pkgs/development/python-modules/optimum-onnx/default.nix
@@ -47,9 +47,6 @@ buildPythonPackage rec {
       onnxruntime
     ];
     # onnxruntime-gpu = [ onnxruntime-gpu ];
-    quality = [
-      ruff
-    ];
   };
 
   pythonImportsCheck = [ "optimum.onnxruntime" ];
