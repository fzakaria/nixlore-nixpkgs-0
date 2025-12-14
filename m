From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deepl: 1.27.0 -> 1.30.0
Date: Sun, 14 Dec 2025 10:02:48 +0000
Message-ID: <470677.patch.57e83bc23cd9@nixpkgs.nixlore.dev>
In-Reply-To: <470677@nixpkgs.nixlore.dev>
References: <470677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470677/commits/57e83bc23cd94112f1791e2ec53058c4d81dd865
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deepl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deepl/default.nix b/pkgs/development/python-modules/deepl/default.nix
index 70d40da21693..3942d0da85d4 100644
--- a/pkgs/development/python-modules/deepl/default.nix
+++ b/pkgs/development/python-modules/deepl/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "deepl";
-  version = "1.27.0";
+  version = "1.30.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jYOlPZWP+pY4j17NZCWp2dkxFEwWwFx6hOzrmhRUu5I=";
+    hash = "sha256-SR2lRdpvYUXbaaGbxEYKj7ZrKTB8aNVfkpeRDNy1d9k=";
   };
 
   nativeBuildInputs = [ poetry-core ];
