From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tableauserverclient: 0.41 -> 0.42
Date: Fri, 06 Feb 2026 01:50:46 +0000
Message-ID: <487492.patch.fd4201bbcab7@nixpkgs.nixlore.dev>
In-Reply-To: <487492@nixpkgs.nixlore.dev>
References: <487492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487492/commits/fd4201bbcab74935891f0c5aea27c707a2b89cdd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tableauserverclient/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tableauserverclient/default.nix b/pkgs/development/python-modules/tableauserverclient/default.nix
index ae1302bb82ce..53230a9ab179 100644
--- a/pkgs/development/python-modules/tableauserverclient/default.nix
+++ b/pkgs/development/python-modules/tableauserverclient/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "tableauserverclient";
-  version = "0.41";
+  version = "0.42";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-5JGXW58OGUZ/tkI7gUURqfVJwivOeMhoB5ol++gaDpU=";
+    hash = "sha256-NHTeAGtLel31OegAu1EuebG8OCumMwkiK4OIghZkocM=";
   };
 
   pythonRelaxDeps = [
