From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] python3Packages.nettigo-air-monitor: use syrupy_5
Date: Sat, 17 Oct 2026 03:58:43 +0000
Message-ID: <575117.patch.498e07400403@nixpkgs.nixlore.dev>
In-Reply-To: <575117@nixpkgs.nixlore.dev>
References: <575117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575117/commits/498e07400403f6c91cc558a35fbca4a6c969447d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nettigo-air-monitor/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nettigo-air-monitor/default.nix b/pkgs/development/python-modules/nettigo-air-monitor/default.nix
index 9bced1712e71..c7bcd74e6030 100644
--- a/pkgs/development/python-modules/nettigo-air-monitor/default.nix
+++ b/pkgs/development/python-modules/nettigo-air-monitor/default.nix
@@ -12,7 +12,7 @@
   pytest-error-for-skips,
   pytestCheckHook,
   setuptools,
-  syrupy,
+  syrupy_5,
   tenacity,
 }:
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytest-error-for-skips
     pytestCheckHook
-    syrupy
+    syrupy_5
   ];
 
   disabledTests = [
