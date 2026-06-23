From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.narwhals: increase tests execution time
Date: Tue, 23 Jun 2026 09:16:43 +0000
Message-ID: <534529.patch.9e8882a55da5@nixpkgs.nixlore.dev>
In-Reply-To: <534529@nixpkgs.nixlore.dev>
References: <534529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534529/commits/9e8882a55da581699f54976464f70ed6390fad69
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

215s to 20s
---
 pkgs/development/python-modules/narwhals/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
index 6b39d0a016a3..c37327e9ea01 100644
--- a/pkgs/development/python-modules/narwhals/default.nix
+++ b/pkgs/development/python-modules/narwhals/default.nix
@@ -16,6 +16,7 @@
   pyarrow,
   pyspark,
   pytest-env,
+  pytest-xdist,
   pytestCheckHook,
   rich,
   sqlframe,
@@ -76,6 +77,7 @@ buildPythonPackage rec {
     duckdb
     hypothesis
     pytest-env
+    pytest-xdist
     pytestCheckHook
   ]
   ++ lib.concatAttrValues optional-dependencies;
