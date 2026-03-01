From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioweenect: 1.1.5 -> 1.1.7
Date: Sun, 01 Mar 2026 22:27:08 +0000
Message-ID: <495634.patch.eca4e2d63112@nixpkgs.nixlore.dev>
In-Reply-To: <495634@nixpkgs.nixlore.dev>
References: <495634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495634/commits/eca4e2d63112df6b66c1a0e7e0e815d65cbf6d41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioweenect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioweenect/default.nix b/pkgs/development/python-modules/aioweenect/default.nix
index a26ab152e97f..8b5339872264 100644
--- a/pkgs/development/python-modules/aioweenect/default.nix
+++ b/pkgs/development/python-modules/aioweenect/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "aioweenect";
-  version = "1.1.5";
+  version = "1.1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eifinger";
     repo = "aioweenect";
     tag = "v${version}";
-    hash = "sha256-2qTjRXQdTExqY5/ckB6UrkmavzjZK/agfL9+o6fXS0M=";
+    hash = "sha256-YaIOCBBfL2lC6EPwBShVbPXiVlic7zK6pNOWjBJ/Y7I=";
   };
 
   postPatch = ''
