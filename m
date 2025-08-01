From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-monitor-query: 1.4.1 -> 2.0.0
Date: Fri, 01 Aug 2025 15:59:03 +0000
Message-ID: <430155.patch.c3a22beeb8db@nixpkgs.nixlore.dev>
In-Reply-To: <430155@nixpkgs.nixlore.dev>
References: <430155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430155/commits/c3a22beeb8dbfd05b880817195f827bd0d344eec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-monitor-query/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-monitor-query/default.nix b/pkgs/development/python-modules/azure-monitor-query/default.nix
index 0077a3a56a44..5150f57a9de7 100644
--- a/pkgs/development/python-modules/azure-monitor-query/default.nix
+++ b/pkgs/development/python-modules/azure-monitor-query/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "azure-monitor-query";
-  version = "1.4.1";
+  version = "2.0.0";
 
   pyproject = true;
 
   src = fetchPypi {
     pname = "azure_monitor_query";
     inherit version;
-    hash = "sha256-cYJOK1d9Jd8NO+u7sFTAahrj68uRgxqbrAuzRNCt32g=";
+    hash = "sha256-ewXy/KxPtn/J93p9TF2YoPMJn7c7V8aewbCAdzmUZxs=";
   };
 
   nativeBuildInputs = [ setuptools ];
