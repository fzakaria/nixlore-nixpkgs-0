From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.funcparserlib: 1.0.1 -> 2.0.0a0
Date: Sun, 24 Aug 2025 05:23:52 +0000
Message-ID: <436369.patch.8a1b49ce4f66@nixpkgs.nixlore.dev>
In-Reply-To: <436369@nixpkgs.nixlore.dev>
References: <436369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436369/commits/8a1b49ce4f662f0379b22acf1cd3f2fa893fbdba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/funcparserlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/funcparserlib/default.nix b/pkgs/development/python-modules/funcparserlib/default.nix
index 4273647c5aba..6b66845eb600 100644
--- a/pkgs/development/python-modules/funcparserlib/default.nix
+++ b/pkgs/development/python-modules/funcparserlib/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "funcparserlib";
-  version = "1.0.1";
+  version = "2.0.0a0";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "vlasovskikh";
     repo = "funcparserlib";
     rev = version;
-    hash = "sha256-LE9ItCaEzEGeahpM3M3sSnDBXEr6uX5ogEkO5x2Jgzc=";
+    hash = "sha256-Iwz0bPlFzOuH2Ax9GayuMGxjfBIt0JtTNCBhC81IMTo=";
   };
 
   nativeBuildInputs = [ poetry-core ];
