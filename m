From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-protocol: 0.0.20 -> 0.0.21
Date: Sun, 15 Nov 2026 20:11:46 +0000
Message-ID: <588726.patch.a356b8945b8d@nixpkgs.nixlore.dev>
In-Reply-To: <588726@nixpkgs.nixlore.dev>
References: <588726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588726/commits/a356b8945b8da0fe994ebae1016621f8ed141e4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/langchain-protocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-protocol/default.nix b/pkgs/development/python-modules/langchain-protocol/default.nix
index 813cb0a4e926..7ffd634843e3 100644
--- a/pkgs/development/python-modules/langchain-protocol/default.nix
+++ b/pkgs/development/python-modules/langchain-protocol/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-protocol";
-  version = "0.0.20";
+  version = "0.0.21";
   pyproject = true;
 
   # Not available vis Github yet; required by langchain-core
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "langchain-ai";
     repo = "agent-protocol";
     tag = "langchain-protocol==${finalAttrs.version}";
-    hash = "sha256-7NGpgDIgD2nOqCQHvYTZYwfJWrlIev8p18KZdg1qTkM=";
+    hash = "sha256-r+pD5szWXzcVVIEHo9cA4IHFXU6yEVcbBdBO2NFDQjQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/streaming/py";
