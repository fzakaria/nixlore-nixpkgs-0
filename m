From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bytecode: 0.17.0 -> 0.18.1
Date: Mon, 06 Jul 2026 18:48:58 +0000
Message-ID: <539040.patch.5e5e22b4e8d1@nixpkgs.nixlore.dev>
In-Reply-To: <539040@nixpkgs.nixlore.dev>
References: <539040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539040/commits/5e5e22b4e8d188fc0932f6529f8bdef75bdb63ef
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switch to the git repo also referenced in
https://pypi.org/project/bytecode/
---
 pkgs/development/python-modules/bytecode/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bytecode/default.nix b/pkgs/development/python-modules/bytecode/default.nix
index 7911b9156a40..5f803209905e 100644
--- a/pkgs/development/python-modules/bytecode/default.nix
+++ b/pkgs/development/python-modules/bytecode/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "bytecode";
-  version = "0.17.0";
+  version = "0.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "vstinner";
+    owner = "MatthieuDartiailh";
     repo = "bytecode";
     tag = version;
-    hash = "sha256-AocS5Z4WkHTR+nO5/4B7oV/fb/ASG0aGrG/722Ioup0=";
+    hash = "sha256-hjPjF7xC7v2dZ6espAcru2sb7/6AEb3D1MYO0ekzJds=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
