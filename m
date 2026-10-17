From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.evosax: 0.3.1 -> 0.3.2
Date: Sat, 17 Oct 2026 15:15:48 +0000
Message-ID: <575299.patch.e84d2d1fd721@nixpkgs.nixlore.dev>
In-Reply-To: <575299@nixpkgs.nixlore.dev>
References: <575299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575299/commits/e84d2d1fd721b5ee336d9af81c15521b4735e56e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/evosax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/evosax/default.nix b/pkgs/development/python-modules/evosax/default.nix
index 66aa3647a67b..e1ce23063204 100644
--- a/pkgs/development/python-modules/evosax/default.nix
+++ b/pkgs/development/python-modules/evosax/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "evosax";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "RobertTLange";
     repo = "evosax";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-iuhqlpwU4puAxzepXAixpBrLajkGNgBxXijwoNX36+8=";
+    hash = "sha256-j+pYgbd/60zbom3QlQi4U1VpEI5pn+QqThQfGhHGqQ8=";
   };
 
   build-system = [ setuptools ];
