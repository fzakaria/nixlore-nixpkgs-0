From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.aerosmart-modbus: 0.3.5 -> 0.3.10
Date: Thu, 03 Dec 2026 01:24:23 +0000
Message-ID: <596878.patch.f73dc714bf0b@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/f73dc714bf0b8139af09905c39616f8efecbe973
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kayloehmann/aerosmart-modbus/compare/0.3.5...0.3.10

Changelog: https://github.com/kayloehmann/aerosmart-modbus/releases/tag/0.3.10
---
 pkgs/development/python-modules/aerosmart-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aerosmart-modbus/default.nix b/pkgs/development/python-modules/aerosmart-modbus/default.nix
index 4f1be8e5956d..b7c3cafa2e42 100644
--- a/pkgs/development/python-modules/aerosmart-modbus/default.nix
+++ b/pkgs/development/python-modules/aerosmart-modbus/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aerosmart-modbus";
-  version = "0.3.5";
+  version = "0.3.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kayloehmann";
     repo = "aerosmart-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-LSBkEnH22llPmUO7UNrAFdoLDNmivneRd1SpvfQAFzU=";
+    hash = "sha256-FrXLdVZZjMilmLllh+jWMrTG2ZZ+n4fyhDqMvMDfjbQ=";
   };
 
   nativeBuildInputs = [
