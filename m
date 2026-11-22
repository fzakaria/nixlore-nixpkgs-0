From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain: 1.5.0 -> 1.5.2
Date: Sun, 22 Nov 2026 19:23:46 +0000
Message-ID: <591818.patch.12a3f8642c60@nixpkgs.nixlore.dev>
In-Reply-To: <591818@nixpkgs.nixlore.dev>
References: <591818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591818/commits/12a3f8642c60b812af74286026c451e4877e35f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 6db168933ccc..7a7180c2dc69 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain";
-  version = "1.5.0";
+  version = "1.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain==${finalAttrs.version}";
-    hash = "sha256-TcVNEGhGja6EpBswH1AT5gvz2RvrcW9DaziinW2D1OQ=";
+    hash = "sha256-vKod7yWBB3Z/8urzsUJcHp4SA+n04e4CagufIql8qMw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/langchain_v1";
