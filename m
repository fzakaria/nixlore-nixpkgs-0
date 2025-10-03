From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbt: 1.11.2 -> 1.11.9
Date: Fri, 03 Oct 2025 03:18:09 +0000
Message-ID: <448132.patch.e56c6a65cdb0@nixpkgs.nixlore.dev>
In-Reply-To: <448132@nixpkgs.nixlore.dev>
References: <448132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448132/commits/e56c6a65cdb01c646db2555f52802e1017e8057c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-core/default.nix b/pkgs/development/python-modules/dbt-core/default.nix
index 242e1c3033be..cc9e3b166253 100644
--- a/pkgs/development/python-modules/dbt-core/default.nix
+++ b/pkgs/development/python-modules/dbt-core/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dbt-core";
-  version = "1.11.2";
+  version = "1.11.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+7q332Te3R6g8HvT1Gwa7vHo8OBmT0/E/CzunBYIvZk=";
+    hash = "sha256-7E8ot5i6CnwhKMrf6xlO7JxzXLaBJY/WUcrTIaaVu4k=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/core";
