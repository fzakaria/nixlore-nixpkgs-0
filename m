From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.grpcio-testing: 1.84.0 -> 1.84.1
Date: Thu, 22 Oct 2026 23:26:05 +0000
Message-ID: <577567.patch.891e80f101ed@nixpkgs.nixlore.dev>
In-Reply-To: <577567@nixpkgs.nixlore.dev>
References: <577567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577567/commits/891e80f101edc8e49be2e9f72af10edf403da43b
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-testing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-testing/default.nix b/pkgs/development/python-modules/grpcio-testing/default.nix
index 817108ca63a6..10873d70d57d 100644
--- a/pkgs/development/python-modules/grpcio-testing/default.nix
+++ b/pkgs/development/python-modules/grpcio-testing/default.nix
@@ -12,13 +12,13 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-testing";
-  version = "1.84.0";
+  version = "1.84.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "grpcio_testing";
     inherit version;
-    hash = "sha256-QT0NHlyGab385gx380aoBryPcUtZfJC/IA9D3sYGJFg=";
+    hash = "sha256-LwZS368ySLe3ETXtK1BaVNRjfQLnOrOtWxfy0YQjPtw=";
   };
 
   postPatch = ''
