From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snowflake-sqlalchemy: 1.8.2 -> 1.10.2
Date: Thu, 11 Dec 2025 04:13:17 +0000
Message-ID: <469805.patch.e7111a6ecff5@nixpkgs.nixlore.dev>
In-Reply-To: <469805@nixpkgs.nixlore.dev>
References: <469805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469805/commits/e7111a6ecff52b144bb50b1b4070d3042987d816
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snowflake-sqlalchemy/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix b/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
index f8235a01f864..fcd81d60f7cd 100644
--- a/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "snowflake-sqlalchemy";
-  version = "1.8.2";
+  version = "1.10.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snowflakedb";
     repo = "snowflake-sqlalchemy";
     tag = "v${version}";
-    hash = "sha256-HxETZOHGfVcjopnoi8h37qanJa4pbjAmBk08u7HLRvA=";
+    hash = "sha256-HGkJ2jtjIZhrzXlvqYb2HV0cgl+O1Rs2J04wLYirFK0=";
   };
 
   build-system = [ hatchling ];
