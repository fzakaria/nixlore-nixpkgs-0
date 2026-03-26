From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-lru: 2.2.0 -> 2.3.0
Date: Thu, 26 Mar 2026 17:18:42 +0000
Message-ID: <503799.patch.588ece7a2578@nixpkgs.nixlore.dev>
In-Reply-To: <503799@nixpkgs.nixlore.dev>
References: <503799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503799/commits/588ece7a2578876b854c1d9c758bf79dc0f0c69e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/async-lru/compare/v2.2.0...v2.3.0

Changelog: https://github.com/aio-libs/async-lru/releases/tag/v2.3.0
---
 pkgs/development/python-modules/async-lru/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/async-lru/default.nix b/pkgs/development/python-modules/async-lru/default.nix
index aacacddbe248..688b05788e6b 100644
--- a/pkgs/development/python-modules/async-lru/default.nix
+++ b/pkgs/development/python-modules/async-lru/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "async-lru";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "async-lru";
     tag = "v${version}";
-    hash = "sha256-/I/FFS5JC64Fsagg3hBQqk/Dw7ONHVXZtybGEmxOdIo=";
+    hash = "sha256-ytmh6tY6AS2VHajCnnRBSi0i57DUu+ikpbil/RwFyYA=";
   };
 
   build-system = [ setuptools ];
