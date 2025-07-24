From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pygments: 2.19.1 -> 2.19.2
Date: Thu, 24 Jul 2025 12:13:37 +0000
Message-ID: <428030.patch.8362fde2cc0b@nixpkgs.nixlore.dev>
In-Reply-To: <428030@nixpkgs.nixlore.dev>
References: <428030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428030/commits/8362fde2cc0b717bd27ae779afeccb125048fdc8
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygments/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
index 7b9829c0a8ee..41337dd70a9a 100644
--- a/pkgs/development/python-modules/pygments/default.nix
+++ b/pkgs/development/python-modules/pygments/default.nix
@@ -15,14 +15,12 @@
 let
   pygments = buildPythonPackage rec {
     pname = "pygments";
-    version = "2.19.1";
+    version = "2.19.2";
     pyproject = true;
 
-    disabled = pythonOlder "3.8"; # 2.18.0 requirement
-
     src = fetchPypi {
       inherit pname version;
-      hash = "sha256-YcFtKoV23AZJ2fOeCJtfArzSf7oQ2PtNzCgXP3pFFR8=";
+      hash = "sha256-Y2yyR3zsf4lSU2lwvFM7xDdDVC9wOSrgJjdGAK3VuIc=";
     };
 
     nativeBuildInputs = [ hatchling ];
