From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/56] python3Packages.py2vega: 0.6.1 -> 0.7.0
Date: Fri, 01 May 2026 21:35:58 +0000
Message-ID: <515623.patch.13e813794660@nixpkgs.nixlore.dev>
In-Reply-To: <515623@nixpkgs.nixlore.dev>
References: <515623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515623/commits/13e8137946609b2ff30685648717f89b71c419cc
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py2vega/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py2vega/default.nix b/pkgs/development/python-modules/py2vega/default.nix
index a4160ef62934..9ddea06e9254 100644
--- a/pkgs/development/python-modules/py2vega/default.nix
+++ b/pkgs/development/python-modules/py2vega/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "py2vega";
-  version = "0.6.1";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "QuantStack";
     repo = "py2vega";
     tag = version;
-    hash = "sha256-M6vrObEj4cB53nvEi1oQdVWABlqGwG3xc2unY44Yhuc=";
+    hash = "sha256-GU4mSOHsU/DPBdKFau6pOYQpaojXOfQIXrSG3skWr/I=";
   };
 
   pythonRelaxDeps = [ "gast" ];
