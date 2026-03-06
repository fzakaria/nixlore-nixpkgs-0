From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pook: 2.1.4 -> 2.1.6
Date: Fri, 06 Mar 2026 13:21:47 +0000
Message-ID: <497219.patch.4e8290f9278f@nixpkgs.nixlore.dev>
In-Reply-To: <497219@nixpkgs.nixlore.dev>
References: <497219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497219/commits/4e8290f9278f34b01383fce1558f2a4b65446378
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pook/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pook/default.nix b/pkgs/development/python-modules/pook/default.nix
index dc94f7cb6ef1..187c570c645e 100644
--- a/pkgs/development/python-modules/pook/default.nix
+++ b/pkgs/development/python-modules/pook/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pook";
-  version = "2.1.4";
+  version = "2.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "h2non";
     repo = "pook";
     tag = "v${version}";
-    hash = "sha256-z0QaMdsX2xLXICgQwnlUD2KsgCn0jB4wO83+6O4B3D8=";
+    hash = "sha256-pStAlxhyZ1eDER17yLYc1r+kGpEZFW+mi0y3nrPA1CQ=";
   };
 
   build-system = [ hatchling ];
