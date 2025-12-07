From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ormsgpack: don't depend on pyinstaller
Date: Sun, 07 Dec 2025 00:30:11 +0000
Message-ID: <468574.patch.1fbe230c966b@nixpkgs.nixlore.dev>
In-Reply-To: <468574@nixpkgs.nixlore.dev>
References: <468574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468574/commits/1fbe230c966bd6174b5467f67d356df95de8690b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ormsgpack/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/ormsgpack/default.nix b/pkgs/development/python-modules/ormsgpack/default.nix
index 0439b7560c7b..8b45f5df0e20 100644
--- a/pkgs/development/python-modules/ormsgpack/default.nix
+++ b/pkgs/development/python-modules/ormsgpack/default.nix
@@ -5,7 +5,6 @@
   cargo,
   rustPlatform,
   rustc,
-  pyinstaller,
 
   # dependencies
   msgpack,
@@ -48,10 +47,6 @@ buildPythonPackage rec {
     msgpack
   ];
 
-  nativeBuildInputs = [
-    pyinstaller
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
     pydantic
