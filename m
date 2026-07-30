From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multimethod: 2.0.2 -> 2.1
Date: Thu, 30 Jul 2026 21:11:43 +0000
Message-ID: <547539.patch.82c534a1520d@nixpkgs.nixlore.dev>
In-Reply-To: <547539@nixpkgs.nixlore.dev>
References: <547539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547539/commits/82c534a1520d25ad1f6604af4f6e31af343dfcee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multimethod/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multimethod/default.nix b/pkgs/development/python-modules/multimethod/default.nix
index a665e018db79..77d267f57ed6 100644
--- a/pkgs/development/python-modules/multimethod/default.nix
+++ b/pkgs/development/python-modules/multimethod/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "multimethod";
-  version = "2.0.2";
+  version = "2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coady";
     repo = "multimethod";
     tag = "v${version}";
-    hash = "sha256-0En3NdLLmS/4bw0I3z9xxKa85tECi1rjmpZyxYuZk3w=";
+    hash = "sha256-tv+j1E8/Z0ohbfWWc1hz2W7haUYprQ8DaU6oJSllEcc=";
   };
 
   nativeBuildInputs = [ setuptools ];
