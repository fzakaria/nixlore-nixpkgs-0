From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.tiny-proxy: 0.2.1 -> 0.3.0
Date: Tue, 17 Nov 2026 09:43:12 +0000
Message-ID: <589427.patch.10e4022c215a@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/10e4022c215a65ffcf237cd3ab9dd6528d07eff0
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/romis2012/tiny-proxy/releases/tag/v0.3.0
---
 pkgs/development/python-modules/tiny-proxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tiny-proxy/default.nix b/pkgs/development/python-modules/tiny-proxy/default.nix
index e7954e98396f..21719e23ae55 100644
--- a/pkgs/development/python-modules/tiny-proxy/default.nix
+++ b/pkgs/development/python-modules/tiny-proxy/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "tiny-proxy";
-  version = "0.2.1";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "romis2012";
     repo = "tiny-proxy";
     tag = "v${version}";
-    hash = "sha256-59T09qcOstl/yfzQmNlTNxGerQethZntwDAHwz/5FFM=";
+    hash = "sha256-zE0SnO4IfX4KynCNQXWTJlHNe3TaZodg4eyriX2RRl8=";
   };
 
   nativeBuildInputs = [ setuptools ];
