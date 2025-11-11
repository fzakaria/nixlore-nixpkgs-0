From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.reactivex: 4.0.4 -> 4.1.0
Date: Tue, 11 Nov 2025 03:59:16 +0000
Message-ID: <460561.patch.aa1fb4cdff48@nixpkgs.nixlore.dev>
In-Reply-To: <460561@nixpkgs.nixlore.dev>
References: <460561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460561/commits/aa1fb4cdff481aebe2e1f936d1e4cb09952e38f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reactivex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reactivex/default.nix b/pkgs/development/python-modules/reactivex/default.nix
index ce3fc948ad7c..31ce4d8ff778 100644
--- a/pkgs/development/python-modules/reactivex/default.nix
+++ b/pkgs/development/python-modules/reactivex/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "reactivex";
-  version = "4.0.4";
+  version = "4.1.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "ReactiveX";
     repo = "RxPY";
     tag = "v${version}";
-    hash = "sha256-W1qYNbYV6Roz1GJtP/vpoPD6KigWaaQOWe1R5DZHlUw=";
+    hash = "sha256-napPfp72gqy43UmkPu1/erhjmJbZypHZQikmjIFVBqA=";
   };
 
   nativeBuildInputs = [ poetry-core ];
