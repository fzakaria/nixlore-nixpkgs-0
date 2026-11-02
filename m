From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylru: 1.3.1 -> 1.3.3
Date: Mon, 02 Nov 2026 10:04:45 +0000
Message-ID: <582171.patch.4ad0295d137c@nixpkgs.nixlore.dev>
In-Reply-To: <582171@nixpkgs.nixlore.dev>
References: <582171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582171/commits/4ad0295d137cfd1df66df5f63a85de75f6936a3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylru/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylru/default.nix b/pkgs/development/python-modules/pylru/default.nix
index 44e2d687c3c3..3259348d8b92 100644
--- a/pkgs/development/python-modules/pylru/default.nix
+++ b/pkgs/development/python-modules/pylru/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pylru";
-  version = "1.3.1";
+  version = "1.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jlhutch";
     repo = "pylru";
     rev = "v${version}";
-    hash = "sha256-3qycUYmnLGiuNsrBOCL/QiRkrPVikaRqVBmQFURDGKs=";
+    hash = "sha256-khnS2ZkKu6o4MOmR8tHIdRf/RW3FJpH1N/2AaMTTNUc=";
   };
 
   build-system = [ setuptools ];
