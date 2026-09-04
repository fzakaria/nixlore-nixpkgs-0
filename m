From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textparser: 0.24.0 -> 0.26.2
Date: Fri, 04 Sep 2026 06:54:20 +0000
Message-ID: <559767.patch.2f4c9a5f43e5@nixpkgs.nixlore.dev>
In-Reply-To: <559767@nixpkgs.nixlore.dev>
References: <559767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559767/commits/2f4c9a5f43e5ae1f305c02c0e1b1609a53bcd43f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textparser/default.nix b/pkgs/development/python-modules/textparser/default.nix
index cb399522743e..5411617f72c2 100644
--- a/pkgs/development/python-modules/textparser/default.nix
+++ b/pkgs/development/python-modules/textparser/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "textparser";
-  version = "0.24.0";
+  version = "0.26.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-VvcI51qp0AKtt22CO6bvFm1+zsHj5MpMHKED+BdWgzU=";
+    hash = "sha256-hZglh2qcOPfDE+4c+ZGlnWtWIyqfZ75tzAp1jYRlT7o=";
   };
 
   build-system = [
