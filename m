From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyprecice: 3.4.0 -> 3.5.0
Date: Mon, 23 Nov 2026 12:31:24 +0000
Message-ID: <592104.patch.c637f5086f05@nixpkgs.nixlore.dev>
In-Reply-To: <592104@nixpkgs.nixlore.dev>
References: <592104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592104/commits/c637f5086f050268156308a8a5932f39a80896d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyprecice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyprecice/default.nix b/pkgs/development/python-modules/pyprecice/default.nix
index 20c1c59aaf1a..89e2bee7147e 100644
--- a/pkgs/development/python-modules/pyprecice/default.nix
+++ b/pkgs/development/python-modules/pyprecice/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pyprecice";
-  version = "3.4.0";
+  version = "3.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "precice";
     repo = "python-bindings";
     tag = "v${version}";
-    hash = "sha256-fKpedgdgXTRVHcTdU996xbIi/b2GlCued8xnL41KHVg=";
+    hash = "sha256-9TsIi7dyLOXDZ/lgZpVFvC93u1TcZE2fdhqLClaGCGQ=";
   };
 
   build-system = [
