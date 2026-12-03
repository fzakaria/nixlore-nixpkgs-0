From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.kaco-modbus: 1.1.0 -> 2.0.0
Date: Thu, 03 Dec 2026 01:25:10 +0000
Message-ID: <596878.patch.8aeec40ef3ff@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/8aeec40ef3ffb72842c66877e1c04a402a8ee186
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/g4bri3lDev/kaco-modbus/compare/v1.1.0...v2.0.0

Changelog: https://github.com/g4bri3lDev/kaco-modbus/releases/tag/v2.0.0
---
 pkgs/development/python-modules/kaco-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kaco-modbus/default.nix b/pkgs/development/python-modules/kaco-modbus/default.nix
index c2e72833beac..50b30f654ce7 100644
--- a/pkgs/development/python-modules/kaco-modbus/default.nix
+++ b/pkgs/development/python-modules/kaco-modbus/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kaco-modbus";
-  version = "1.1.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "g4bri3lDev";
     repo = "kaco-modbus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qI+cUKZTX8rf/KBPDM6X6HJWPnU0c3yGQh02akeTTtw=";
+    hash = "sha256-zGGz5bIDv4F5TkdczwgSv8Ah4nuZpZ5mXjXFTCEsLDA=";
   };
 
   build-system = [ hatchling ];
