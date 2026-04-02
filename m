From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.skl2onnx: add import check
Date: Thu, 02 Apr 2026 09:11:59 +0000
Message-ID: <505958.patch.d31cf4a3206f@nixpkgs.nixlore.dev>
In-Reply-To: <505958@nixpkgs.nixlore.dev>
References: <505958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505958/commits/d31cf4a3206f72382dd5bd5a53917274be56d4d5
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skl2onnx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/skl2onnx/default.nix b/pkgs/development/python-modules/skl2onnx/default.nix
index af953ccd7ffa..21be7c7cbb17 100644
--- a/pkgs/development/python-modules/skl2onnx/default.nix
+++ b/pkgs/development/python-modules/skl2onnx/default.nix
@@ -51,6 +51,8 @@ buildPythonPackage rec {
   # Core dump
   doCheck = false;
 
+  pythonImportsCheck = [ "skl2onnx" ];
+
   meta = {
     description = "Convert scikit-learn models to ONNX";
     license = with lib.licenses; [ asl20 ];
