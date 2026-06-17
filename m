From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.swh-export: don't depend on pytest-kafka
Date: Wed, 17 Jun 2026 18:14:46 +0000
Message-ID: <532742.patch.e69cbaeb03c5@nixpkgs.nixlore.dev>
In-Reply-To: <532742@nixpkgs.nixlore.dev>
References: <532742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532742/commits/e69cbaeb03c5f9be79105f6dd633480b91ed646c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-export/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-export/default.nix b/pkgs/development/python-modules/swh-export/default.nix
index 0b6890e4447f..398394752106 100644
--- a/pkgs/development/python-modules/swh-export/default.nix
+++ b/pkgs/development/python-modules/swh-export/default.nix
@@ -18,7 +18,6 @@
   swh-storage,
   pytestCheckHook,
   pytest-click,
-  pytest-kafka,
   pytest-mock,
   tzdata,
   pkgs,
@@ -67,7 +66,6 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-click
-    pytest-kafka
     pytest-mock
     pkgs.zstd
     pkgs.pv
