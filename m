From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.epitran: 1.34.0 -> 1.35.1
Date: Fri, 01 May 2026 04:44:22 +0000
Message-ID: <515293.patch.d8132a95372e@nixpkgs.nixlore.dev>
In-Reply-To: <515293@nixpkgs.nixlore.dev>
References: <515293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515293/commits/d8132a95372eeb8638cebb0ee34bcd338a7b0434
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/epitran/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/epitran/default.nix b/pkgs/development/python-modules/epitran/default.nix
index de3f2afa1c2b..594e880e3a93 100644
--- a/pkgs/development/python-modules/epitran/default.nix
+++ b/pkgs/development/python-modules/epitran/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "epitran";
-  version = "1.34.0";
+  version = "1.35.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dmort27";
     repo = "epitran";
     tag = "v${version}";
-    hash = "sha256-LKESBSLn2gpXx8kEXmykEkTboIMiS5gZ2Kb9rj1lDTk=";
+    hash = "sha256-XXEZEptrVH+wfWm85B8yZ+RI+6AUZjWFKMjst/V7aE0=";
   };
 
   build-system = [
