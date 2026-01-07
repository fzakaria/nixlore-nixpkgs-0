From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lsprotocol_2023: 2023.0.1 -> 2025.0.0
Date: Wed, 07 Jan 2026 00:52:28 +0000
Message-ID: <477604.patch.c5f93033bebc@nixpkgs.nixlore.dev>
In-Reply-To: <477604@nixpkgs.nixlore.dev>
References: <477604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477604/commits/c5f93033bebc00c4c16230702a650d5c4ea829f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lsprotocol/2023.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lsprotocol/2023.nix b/pkgs/development/python-modules/lsprotocol/2023.nix
index 719014d3fa6d..aaadea3e03d7 100644
--- a/pkgs/development/python-modules/lsprotocol/2023.nix
+++ b/pkgs/development/python-modules/lsprotocol/2023.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "lsprotocol";
-  version = "2023.0.1";
+  version = "2025.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "lsprotocol";
     tag = version;
-    hash = "sha256-PHjLKazMaT6W4Lve1xNxm6hEwqE3Lr2m5L7Q03fqb68=";
+    hash = "sha256-DrWXHMgDZSQQ6vsmorThMrUTX3UQU+DajSEOdxoXrFQ=";
   };
 
   sourceRoot = "${src.name}/packages/python";
