From: "Lucien Dufour" <lucien.buchmann@dufour.aero>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docutils: 0.21.2 -> 0.22.3
Date: Thu, 18 Dec 2025 07:56:23 +0000
Message-ID: <471917.patch.da3c5f837e74@nixpkgs.nixlore.dev>
In-Reply-To: <471917@nixpkgs.nixlore.dev>
References: <471917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471917/commits/da3c5f837e747e9bbddca5569bfbf3726160c298
X-GitHub-Login: LucienDufour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
index 2c9f3da24333..a4e6363d610e 100644
--- a/pkgs/development/python-modules/docutils/default.nix
+++ b/pkgs/development/python-modules/docutils/default.nix
@@ -14,12 +14,12 @@
 let
   self = buildPythonPackage rec {
     pname = "docutils";
-    version = "0.21.2";
+    version = "0.22.3";
     pyproject = true;
 
     src = fetchurl {
       url = "mirror://sourceforge/docutils/docutils-${version}.tar.gz";
-      hash = "sha256-OmsYcy7fGC2qPNEndbuzOM9WkUaPke7rEJ3v9uv6mG8=";
+      hash = "sha256-IUhq5zDkyp9iJnexQSuHmvF5Hvz7pRfkxvYL5UP8jN0=";
     };
 
     build-system = [ flit-core ];
