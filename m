From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.pixelmatch: use pytest-benchmark-stub
Date: Sat, 07 Nov 2026 03:07:26 +0000
Message-ID: <584255.patch.47490f716c44@nixpkgs.nixlore.dev>
In-Reply-To: <584255@nixpkgs.nixlore.dev>
References: <584255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584255/commits/47490f716c44d24f8640d9a9fb2b5a0ec7c76933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pixelmatch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pixelmatch/default.nix b/pkgs/development/python-modules/pixelmatch/default.nix
index 0021639a0062..8b16574c2860 100644
--- a/pkgs/development/python-modules/pixelmatch/default.nix
+++ b/pkgs/development/python-modules/pixelmatch/default.nix
@@ -5,7 +5,7 @@
   pillow,
   poetry-core,
   pytestCheckHook,
-  pytest-benchmark,
+  pytest-benchmark-stub,
 }:
 let
   owner = "whtsky";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pillow
-    pytest-benchmark
+    pytest-benchmark-stub
     pytestCheckHook
   ];
 
