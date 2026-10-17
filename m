From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] python3Packages.pyfirefly: use syrupy_5
Date: Sat, 17 Oct 2026 03:58:51 +0000
Message-ID: <575117.patch.6b5bfa9b73c3@nixpkgs.nixlore.dev>
In-Reply-To: <575117@nixpkgs.nixlore.dev>
References: <575117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575117/commits/6b5bfa9b73c30422552a2541c68ce072e737eb39
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfirefly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfirefly/default.nix b/pkgs/development/python-modules/pyfirefly/default.nix
index faf096148a8f..768b3a3b2dce 100644
--- a/pkgs/development/python-modules/pyfirefly/default.nix
+++ b/pkgs/development/python-modules/pyfirefly/default.nix
@@ -10,7 +10,7 @@
   pyprojectVersionPatchHook,
   pytest-cov-stub,
   pytestCheckHook,
-  syrupy,
+  syrupy_5,
   yarl,
 }:
 
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     aresponses
     pytest-cov-stub
     pytestCheckHook
-    syrupy
+    syrupy_5
   ];
 
   meta = {
