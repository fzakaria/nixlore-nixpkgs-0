From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-lru: 2.4.0 -> 2.5.0
Date: Fri, 11 Dec 2026 00:04:29 +0000
Message-ID: <600563.patch.aebd59bf2a4c@nixpkgs.nixlore.dev>
In-Reply-To: <600563@nixpkgs.nixlore.dev>
References: <600563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600563/commits/aebd59bf2a4ca6c7cce4882d4f003bba364cb68a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/async-lru/compare/v2.4.0...v2.5.0

Changelog: https://github.com/aio-libs/async-lru/releases/tag/v2.5.0
---
 pkgs/development/python-modules/async-lru/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/async-lru/default.nix b/pkgs/development/python-modules/async-lru/default.nix
index 8bb36067dc46..347572347314 100644
--- a/pkgs/development/python-modules/async-lru/default.nix
+++ b/pkgs/development/python-modules/async-lru/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "async-lru";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "async-lru";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QhzAHU9y1Wdckd6ZrdVvSU0BcO3TaTr6X5QrPNQ/pvM=";
+    hash = "sha256-BN1jINNHis3oI8Bp/JF+dMcpJNHePiQx2O1vtM+TJIQ=";
   };
 
   build-system = [ setuptools ];
