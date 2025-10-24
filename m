From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yappi: 1.6.10 -> 1.7.3
Date: Fri, 24 Oct 2025 18:19:10 +0000
Message-ID: <455318.patch.1a8f9a301404@nixpkgs.nixlore.dev>
In-Reply-To: <455318@nixpkgs.nixlore.dev>
References: <455318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455318/commits/1a8f9a30140404b10195a879905c69695d56b8f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yappi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yappi/default.nix b/pkgs/development/python-modules/yappi/default.nix
index 3590f22ba67a..632abace88e2 100644
--- a/pkgs/development/python-modules/yappi/default.nix
+++ b/pkgs/development/python-modules/yappi/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "yappi";
-  version = "1.6.10";
+  version = "1.7.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "sumerc";
     repo = "yappi";
     tag = version;
-    hash = "sha256-RVa8IzyRuIQMfI0DhKdybJBBwqmyc2KI8XjD0PKQ8M8=";
+    hash = "sha256-YbWPx5Wf1s1UCCiDCInw66VnZ005LfON81MN3phT+fU=";
   };
 
   patches = [ ./tests.patch ];
