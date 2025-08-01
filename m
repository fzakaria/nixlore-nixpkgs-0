From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchprofile: 0.0.3 -> 0.0.4
Date: Fri, 01 Aug 2025 11:23:59 +0000
Message-ID: <430089.patch.647d687dd646@nixpkgs.nixlore.dev>
In-Reply-To: <430089@nixpkgs.nixlore.dev>
References: <430089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430089/commits/647d687dd646c713744906d88f3a17cc0497f012
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchprofile/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torchprofile/default.nix b/pkgs/development/python-modules/torchprofile/default.nix
index 2326d76c69c4..c4cee730aec0 100644
--- a/pkgs/development/python-modules/torchprofile/default.nix
+++ b/pkgs/development/python-modules/torchprofile/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "torchprofile";
-  version = "0.0.3";
+  version = "0.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zhijian-liu";
     repo = "torchprofile";
     tag = "v${version}";
-    hash = "sha256-6vxZHQwBjKpy288wcANdJ9gmvIOZloLv+iN76TtqYAI=";
+    hash = "sha256-ynRrGHzroyv8T8fggJAag7u6XBOx+uN49HSIe46Bcek=";
   };
 
   build-system = [
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/zhijian-liu/torchprofile/releases/tag/v${version}";
+    changelog = "https://github.com/zhijian-liu/torchprofile/releases/tag/${src.tag}";
     description = "General and accurate MACs / FLOPs profiler for PyTorch models";
     homepage = "https://github.com/zhijian-liu/torchprofile";
     license = lib.licenses.mit;
