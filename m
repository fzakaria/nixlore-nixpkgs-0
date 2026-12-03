From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.fronius-modbus: 0.2.0 -> 0.4.0
Date: Thu, 03 Dec 2026 01:24:54 +0000
Message-ID: <596878.patch.880305fb3c1f@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/880305fb3c1feee2620eaa4dd4555f01d69dd84a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/farmio/fronius-modbus/compare/0.2.0...0.4.0

Changelog: https://github.com/farmio/fronius-modbus/releases/tag/0.4.0
---
 pkgs/development/python-modules/fronius-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fronius-modbus/default.nix b/pkgs/development/python-modules/fronius-modbus/default.nix
index c07fe56d6c1c..1f2383a05735 100644
--- a/pkgs/development/python-modules/fronius-modbus/default.nix
+++ b/pkgs/development/python-modules/fronius-modbus/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fronius-modbus";
-  version = "0.2.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "farmio";
     repo = "fronius-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-P7zTFB3xpuJ7oEQqwd/Vbn+Kush5eVjpYPlgZO8O9vE=";
+    hash = "sha256-ZwvRHNqZB8w7WwgNJRd9XbBN8SgQgEiwfkezq783eG0=";
   };
 
   build-system = [
