From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esptool: 5.4.0 -> 5.5.0
Date: Mon, 12 Oct 2026 21:44:45 +0000
Message-ID: <573394.patch.43a11ef31e20@nixpkgs.nixlore.dev>
In-Reply-To: <573394@nixpkgs.nixlore.dev>
References: <573394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573394/commits/43a11ef31e20b295ff8d53ae787e408bf0c8dd85
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/espressif/esptool/compare/v5.4.0...v5.5.0

Changelog: https://github.com/espressif/esptool/blob/v5.5.0/CHANGELOG.md
---
 pkgs/by-name/es/esptool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esptool/package.nix b/pkgs/by-name/es/esptool/package.nix
index c060967da07d..3cccb84544f4 100644
--- a/pkgs/by-name/es/esptool/package.nix
+++ b/pkgs/by-name/es/esptool/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "esptool";
-  version = "5.4.0";
+  version = "5.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "espressif";
     repo = "esptool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oQdRwPQvIqK9m5h1Tah+1ltSHD4KQ4xf1rTXDhxv2+o=";
+    hash = "sha256-Z+hTFGGFVZWJKBkWbaD2ZIhb1veByWQUs/pfS1o9uck=";
   };
 
   postPatch = ''
