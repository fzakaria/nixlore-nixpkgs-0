From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyindego: 3.2.2 -> 3.2.3
Date: Sat, 01 Aug 2026 07:47:55 +0000
Message-ID: <547992.patch.9c67fb0ac1a3@nixpkgs.nixlore.dev>
In-Reply-To: <547992@nixpkgs.nixlore.dev>
References: <547992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547992/commits/9c67fb0ac1a3f910271c5e0361757c64c5358473
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyindego/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyindego/default.nix b/pkgs/development/python-modules/pyindego/default.nix
index d3a082afc811..f1f0244e01ef 100644
--- a/pkgs/development/python-modules/pyindego/default.nix
+++ b/pkgs/development/python-modules/pyindego/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "pyindego";
-  version = "3.2.2";
+  version = "3.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sander1988";
     repo = "pyIndego";
     tag = version;
-    hash = "sha256-x8/MSbn+urmArQCyxZU1JEUyATJsPzp7bflymE+1rkk=";
+    hash = "sha256-fg9fYL+xXchRHjEh6rb+rMEyUpm11rPsIuDknspzbf8=";
   };
 
   postPatch = ''
