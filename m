From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bce-python-sdk: 0.9.59 -> 0.9.63
Date: Sat, 10 Jan 2026 16:19:38 +0000
Message-ID: <478763.patch.74aa977dce57@nixpkgs.nixlore.dev>
In-Reply-To: <478763@nixpkgs.nixlore.dev>
References: <478763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478763/commits/74aa977dce57c49cf0b954c43bb47d08f3258eae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bce-python-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
index a94416c3ba47..ae8cfff87abf 100644
--- a/pkgs/development/python-modules/bce-python-sdk/default.nix
+++ b/pkgs/development/python-modules/bce-python-sdk/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "0.9.59";
+  version = "0.9.63";
 in
 buildPythonPackage {
   pname = "bce-python-sdk";
@@ -19,7 +19,7 @@ buildPythonPackage {
   src = fetchPypi {
     pname = "bce_python_sdk";
     inherit version;
-    hash = "sha256-VK0JOUsKW6+Mjvh6yRn50RHBsFNghihrgK2nFlHY5Mg=";
+    hash = "sha256-DIC8OsEooKFEuuO43/Hzl/QsMLNvdnfjo52N+Od7EIg=";
   };
 
   patches = [
