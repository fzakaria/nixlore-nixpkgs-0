From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python3Packages.vehicle: use syrupy_5
Date: Sat, 17 Oct 2026 03:58:50 +0000
Message-ID: <575117.patch.c744b03c7699@nixpkgs.nixlore.dev>
In-Reply-To: <575117@nixpkgs.nixlore.dev>
References: <575117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575117/commits/c744b03c7699b9605427dca787af46810a8102a4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vehicle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vehicle/default.nix b/pkgs/development/python-modules/vehicle/default.nix
index f93df8a084d2..f4fb5eb7936c 100644
--- a/pkgs/development/python-modules/vehicle/default.nix
+++ b/pkgs/development/python-modules/vehicle/default.nix
@@ -11,7 +11,7 @@
   pytest-cov-stub,
   pytestCheckHook,
   rich,
-  syrupy,
+  syrupy_5,
   typer,
   yarl,
 }:
@@ -55,7 +55,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
-    syrupy
+    syrupy_5
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
