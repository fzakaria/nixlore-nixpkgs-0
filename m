From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.objexplore: 1.6.2 -> 1.5.4
Date: Sat, 23 Aug 2025 19:06:36 +0000
Message-ID: <436265.patch.dd37881fd4c5@nixpkgs.nixlore.dev>
In-Reply-To: <436265@nixpkgs.nixlore.dev>
References: <436265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436265/commits/dd37881fd4c5a379508aa6644897ccda23638ff5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/objexplore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/objexplore/default.nix b/pkgs/development/python-modules/objexplore/default.nix
index a23561876a1e..dd5b6a3b82fe 100644
--- a/pkgs/development/python-modules/objexplore/default.nix
+++ b/pkgs/development/python-modules/objexplore/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage {
   pname = "objexplore";
-  version = "1.6.2";
+  version = "1.5.4";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
