From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] das: relax pandas
Date: Wed, 19 Aug 2026 14:15:37 +0000
Message-ID: <554321.patch.96edaf43bb32@nixpkgs.nixlore.dev>
In-Reply-To: <554321@nixpkgs.nixlore.dev>
References: <554321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554321/commits/96edaf43bb324ca089cdc7aec54f8fa1bc4204a0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/das/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/das/package.nix b/pkgs/by-name/da/das/package.nix
index 05013391e75f..8fdd7af701c3 100644
--- a/pkgs/by-name/da/das/package.nix
+++ b/pkgs/by-name/da/das/package.nix
@@ -22,6 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "defusedxml"
     "netaddr"
     "networkx"
+    "pandas"
     "plotly"
   ];
 
@@ -42,9 +43,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "das" ];
 
-  nativeCheckInputs = [
-    versionCheckHook
-  ];
+  nativeCheckInputs = [ versionCheckHook ];
 
   meta = {
     description = "Divide full port scan results and use it for targeted Nmap runs";
