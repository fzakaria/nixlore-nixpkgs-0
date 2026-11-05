From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] python3Packages.botocore-stubs: 1.43.123 -> 1.43.124
Date: Thu, 05 Nov 2026 00:42:23 +0000
Message-ID: <583400.patch.6c4b4d66b107@nixpkgs.nixlore.dev>
In-Reply-To: <583400@nixpkgs.nixlore.dev>
References: <583400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583400/commits/6c4b4d66b107252accfe85bface292b9f19db61e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index 3c20b92e4850..a69dafd9b7dd 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "botocore-stubs";
-  version = "1.43.123";
+  version = "1.43.124";
   pyproject = true;
 
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-jA0X7IRk4yCXyxcW9FU2qSoZetNgEceV/kQHJFYwyVI=";
+    hash = "sha256-MeCFFspR0Fs82/QQr5THCESwm5n4k9QZrH0dIGXwCe4=";
   };
 
   build-system = [ setuptools ];
