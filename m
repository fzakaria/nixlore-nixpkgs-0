From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yagrc: 1.1.2 -> 1.1.3
Date: Thu, 26 Mar 2026 15:22:29 +0000
Message-ID: <503773.patch.945c71a5eb1b@nixpkgs.nixlore.dev>
In-Reply-To: <503773@nixpkgs.nixlore.dev>
References: <503773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503773/commits/945c71a5eb1ba45a3fa43ceaeac15b7e5fc03eda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yagrc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yagrc/default.nix b/pkgs/development/python-modules/yagrc/default.nix
index e92154003513..fb85b5fee809 100644
--- a/pkgs/development/python-modules/yagrc/default.nix
+++ b/pkgs/development/python-modules/yagrc/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "yagrc";
-  version = "1.1.2";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sparky8512";
     repo = "yagrc";
     tag = "v${version}";
-    hash = "sha256-nqUzDJfLsI8n8UjfCuOXRG6T8ibdN6fSGPPxm5RJhQk=";
+    hash = "sha256-7Bfelh4U/TyKkFzu/orBZ2BwI3CrXMgfzh9psTgF4vQ=";
   };
 
   build-system = [
