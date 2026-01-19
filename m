From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/47] python3Packages.starlette: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:45 +0000
Message-ID: <481668.patch.ff47585407cc@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/ff47585407cc901e7ed85de1fb4ebd7e0d3e67d2
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/starlette/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
index eefb85904013..af9c1a98e96a 100644
--- a/pkgs/development/python-modules/starlette/default.nix
+++ b/pkgs/development/python-modules/starlette/default.nix
@@ -19,7 +19,6 @@
 
   # tests
   pytestCheckHook,
-  pythonOlder,
   trio,
 
   # reverse dependencies
@@ -40,7 +39,7 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
-  dependencies = [ anyio ] ++ lib.optionals (pythonOlder "3.10") [ typing-extensions ];
+  dependencies = [ anyio ];
 
   optional-dependencies.full = [
     itsdangerous
