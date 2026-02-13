From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.heatshrink2: 0.13.0 -> 0.14.0
Date: Fri, 13 Feb 2026 08:32:45 +0000
Message-ID: <490044.patch.b0dd8b54a21b@nixpkgs.nixlore.dev>
In-Reply-To: <490044@nixpkgs.nixlore.dev>
References: <490044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490044/commits/b0dd8b54a21b7394191f84ced7d529abd79723f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/heatshrink2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/heatshrink2/default.nix b/pkgs/development/python-modules/heatshrink2/default.nix
index e651250c3fd5..5784d56c221f 100644
--- a/pkgs/development/python-modules/heatshrink2/default.nix
+++ b/pkgs/development/python-modules/heatshrink2/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage rec {
   pname = "heatshrink2";
-  version = "0.13.0";
+  version = "0.14.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     repo = "pyheatshrink";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-gspMd3Fyxe2/GhZYdKjVcZXRlslay3jO4jZuVG79G44=";
+    hash = "sha256-2bCk9bS/6hjbBJ30fpTt750A3vAvq4HOXmbpxOLRuj4=";
   };
 
   pythonImportsCheck = [ "heatshrink2" ];
