From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygraphviz: 2.0.3 -> 2.0.4
Date: Thu, 15 Oct 2026 20:13:47 +0000
Message-ID: <574586.patch.174aed18de99@nixpkgs.nixlore.dev>
In-Reply-To: <574586@nixpkgs.nixlore.dev>
References: <574586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574586/commits/174aed18de999be786ab897c811334d73d0ffb94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygraphviz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
index 32ad80b8e08c..2f32394f8ea9 100644
--- a/pkgs/development/python-modules/pygraphviz/default.nix
+++ b/pkgs/development/python-modules/pygraphviz/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pygraphviz";
-  version = "2.0.3";
+  version = "2.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygraphviz";
     repo = "pygraphviz";
     tag = "pygraphviz-${finalAttrs.version}";
-    hash = "sha256-RG3XIV0CF2pXdqJIfSWQzpfYBCl6D5AjMA4Z0zxqtxM=";
+    hash = "sha256-PPRpBXL+AuGukLXehFvRpZ9LCJSeVXf51ktPrsIlEys=";
   };
 
   patches = [
