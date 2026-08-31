From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rucio: 41.2.0 -> 41.2.1
Date: Mon, 31 Aug 2026 13:30:58 +0000
Message-ID: <558392.patch.dd24d88af5e5@nixpkgs.nixlore.dev>
In-Reply-To: <558392@nixpkgs.nixlore.dev>
References: <558392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558392/commits/dd24d88af5e5a755d5ee672071cae2d70195c7d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rucio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
index 5d93837b965c..dc852ae74eca 100644
--- a/pkgs/development/python-modules/rucio/default.nix
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -40,13 +40,13 @@
 }:
 
 let
-  version = "41.2.0";
+  version = "41.2.1";
 
   src = fetchFromGitHub {
     owner = "rucio";
     repo = "rucio";
     tag = version;
-    hash = "sha256-jXomZpAfWJUc3Jw6ZJH++e9XAhDE9pkL+610bKLDJGg=";
+    hash = "sha256-L7ndGKCtdOqJVw2a04XVJsU/ghXVENU1rS6MptLGKYQ=";
   };
 in
 buildPythonPackage {
