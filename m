From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] python3Packages.pycardano: add aciceri as maintainer
Date: Thu, 31 Jul 2025 14:08:21 +0000
Message-ID: <429859.patch.30f66dc05250@nixpkgs.nixlore.dev>
In-Reply-To: <429859@nixpkgs.nixlore.dev>
References: <429859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429859/commits/30f66dc052508755960a83b1e9d3c6c4c9777e68
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycardano/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycardano/default.nix b/pkgs/development/python-modules/pycardano/default.nix
index bac7db0882db..ee716184f4ce 100644
--- a/pkgs/development/python-modules/pycardano/default.nix
+++ b/pkgs/development/python-modules/pycardano/default.nix
@@ -87,7 +87,7 @@ buildPythonPackage rec {
     description = "Lightweight Cardano library in Python";
     homepage = "https://github.com/Python-Cardano/pycardano";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ aciceri ];
     # https://github.com/Python-Cardano/pycardano/blob/v0.13.2/Makefile#L26-L39
     # cbor2 with C extensions fail tests due to differences in used sized vs unsized arrays
     # more info: https://github.com/NixOS/nixpkgs/pull/402433#issuecomment-2916520286
