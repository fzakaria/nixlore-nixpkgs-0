From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/73] python3Packages.pykaleidescape: 1.1.3 -> 1.1.6
Date: Wed, 06 May 2026 16:42:21 +0000
Message-ID: <517365.patch.49340e2a2257@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/49340e2a225713cfaea519f244373b86a9bc6ca7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SteveEasley/pykaleidescape/compare/v1.1.3...v1.1.6

Changelog: https://github.com/SteveEasley/pykaleidescape/releases/tag/v1.1.6
---
 pkgs/development/python-modules/pykaleidescape/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykaleidescape/default.nix b/pkgs/development/python-modules/pykaleidescape/default.nix
index 429393391dfc..ccfa1f0ae64f 100644
--- a/pkgs/development/python-modules/pykaleidescape/default.nix
+++ b/pkgs/development/python-modules/pykaleidescape/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pykaleidescape";
-  version = "1.1.3";
+  version = "1.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SteveEasley";
     repo = "pykaleidescape";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IA6BefKBFMfatiaw+Ye8NdYZ6BDlR1z4L+YkZ4Iy3Wg=";
+    hash = "sha256-irXm1kX9gy6XU1PWvFKG2IeUE7raKI2C0I6Vge1ZKsI=";
   };
 
   build-system = [ setuptools ];
@@ -44,6 +44,8 @@ buildPythonPackage (finalAttrs: {
     # stuck in EpollSelector.poll()
     "test_manual_disconnect"
     "test_concurrency"
+    "test_reconnect_calls_on_reconnect"
+    "test_refresh_after_reconnect"
   ];
 
   meta = {
