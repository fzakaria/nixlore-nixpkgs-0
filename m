From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] python3Packages.python-roborock: use syrupy_5
Date: Sat, 17 Oct 2026 03:58:42 +0000
Message-ID: <575117.patch.eb79fd24b42a@nixpkgs.nixlore.dev>
In-Reply-To: <575117@nixpkgs.nixlore.dev>
References: <575117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575117/commits/eb79fd24b42a16e723d8b8ab91ebe767ff4c8ec4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-roborock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index 6a5494cb1eee..09366a80acaf 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -21,7 +21,7 @@
   pyyaml,
   vacuum-map-parser-roborock,
   click-shell,
-  syrupy,
+  syrupy_5,
   writableTmpDirAsHomeHook,
   zmqtt,
 }:
@@ -69,7 +69,7 @@ buildPythonPackage (finalAttrs: {
     freezegun
     pytest-asyncio
     pytestCheckHook
-    syrupy
+    syrupy_5
     writableTmpDirAsHomeHook
     zmqtt
   ]
