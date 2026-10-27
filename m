From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.async-lru: 2.3.0 -> 2.4.0
Date: Tue, 27 Oct 2026 05:48:26 +0000
Message-ID: <579544.patch.e65f5523424e@nixpkgs.nixlore.dev>
In-Reply-To: <579544@nixpkgs.nixlore.dev>
References: <579544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579544/commits/e65f5523424e01536b18b2659bbf592665c67dee
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/async-lru/compare/v2.3.0...v2.4.0

Changelog: https://github.com/aio-libs/async-lru/releases/tag/v2.4.0
---
 pkgs/development/python-modules/async-lru/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/async-lru/default.nix b/pkgs/development/python-modules/async-lru/default.nix
index 688b05788e6b..918cbcf8be48 100644
--- a/pkgs/development/python-modules/async-lru/default.nix
+++ b/pkgs/development/python-modules/async-lru/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "async-lru";
-  version = "2.3.0";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "async-lru";
     tag = "v${version}";
-    hash = "sha256-ytmh6tY6AS2VHajCnnRBSi0i57DUu+ikpbil/RwFyYA=";
+    hash = "sha256-QhzAHU9y1Wdckd6ZrdVvSU0BcO3TaTr6X5QrPNQ/pvM=";
   };
 
   build-system = [ setuptools ];
