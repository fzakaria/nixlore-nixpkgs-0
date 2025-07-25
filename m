From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pygments: 2.19.1 -> 2.19.2
Date: Fri, 25 Jul 2025 18:37:05 +0000
Message-ID: <428416.patch.aeb80b004227@nixpkgs.nixlore.dev>
In-Reply-To: <428416@nixpkgs.nixlore.dev>
References: <428416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428416/commits/aeb80b0042275bad0b223922d5acf58b024f13f7
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygments/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
index 7b9829c0a8ee..263612027fdd 100644
--- a/pkgs/development/python-modules/pygments/default.nix
+++ b/pkgs/development/python-modules/pygments/default.nix
@@ -15,14 +15,14 @@
 let
   pygments = buildPythonPackage rec {
     pname = "pygments";
-    version = "2.19.1";
+    version = "2.19.2";
     pyproject = true;
 
     disabled = pythonOlder "3.8"; # 2.18.0 requirement
 
     src = fetchPypi {
       inherit pname version;
-      hash = "sha256-YcFtKoV23AZJ2fOeCJtfArzSf7oQ2PtNzCgXP3pFFR8=";
+      hash = "sha256-Y2yyR3zsf4lSU2lwvFM7xDdDVC9wOSrgJjdGAK3VuIc=";
     };
 
     nativeBuildInputs = [ hatchling ];
