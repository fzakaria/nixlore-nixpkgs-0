From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mashumaro: 3.22 -> 3.23
Date: Tue, 10 Nov 2026 20:36:21 +0000
Message-ID: <586377.patch.010260e7e5f3@nixpkgs.nixlore.dev>
In-Reply-To: <586377@nixpkgs.nixlore.dev>
References: <586377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586377/commits/010260e7e5f3757d70470a2dd7151ff50a0a7eef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Fatal1ty/mashumaro/compare/v3.22...v3.23

Changelog: https://github.com/Fatal1ty/mashumaro/releases/tag/v3.23
---
 pkgs/development/python-modules/mashumaro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mashumaro/default.nix b/pkgs/development/python-modules/mashumaro/default.nix
index 5c8c5ea9c2c7..bfa129f3205a 100644
--- a/pkgs/development/python-modules/mashumaro/default.nix
+++ b/pkgs/development/python-modules/mashumaro/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "mashumaro";
-  version = "3.22";
+  version = "3.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Fatal1ty";
     repo = "mashumaro";
     tag = "v${version}";
-    hash = "sha256-/aAyylHOEjSmcjb+OKDNY0OOlR2JXepvVpVsfGbKSyw=";
+    hash = "sha256-1zjQBQ/19Fzx/V5DQr7mhSQZZHkONOMUnFWJnBc42tc=";
   };
 
   build-system = [ setuptools ];
