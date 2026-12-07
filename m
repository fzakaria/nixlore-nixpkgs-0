From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weaviate-client: 4.24.1 -> 4.25.1
Date: Mon, 07 Dec 2026 10:35:36 +0000
Message-ID: <598701.patch.69adb3fd26f4@nixpkgs.nixlore.dev>
In-Reply-To: <598701@nixpkgs.nixlore.dev>
References: <598701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598701/commits/69adb3fd26f41f6d8f3f9a97fb563b6d3b3a6cbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weaviate-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
index e084af565bb4..245d87eee1d4 100644
--- a/pkgs/development/python-modules/weaviate-client/default.nix
+++ b/pkgs/development/python-modules/weaviate-client/default.nix
@@ -30,7 +30,7 @@
 
 buildPythonPackage rec {
   pname = "weaviate-client";
-  version = "4.24.1";
+  version = "4.25.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     owner = "weaviate";
     repo = "weaviate-python-client";
     tag = "v${version}";
-    hash = "sha256-llA7AJ+uVOsX5uVtJEvM1B9xcPuWWhWv2LuqII7Qq+Q=";
+    hash = "sha256-Es8nr5irM+S8VMveVAIvRqm0JaMzVbFZzX06besqtxg=";
   };
 
   pythonRelaxDeps = [
