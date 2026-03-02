From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dissect-volume: 3.17 -> 3.18
Date: Mon, 02 Mar 2026 21:30:01 +0000
Message-ID: <495975.patch.1e17b02e6a87@nixpkgs.nixlore.dev>
In-Reply-To: <495975@nixpkgs.nixlore.dev>
References: <495975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495975/commits/1e17b02e6a8785338adf147bbeeb9c92a58d047a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect-volume/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-volume/default.nix b/pkgs/development/python-modules/dissect-volume/default.nix
index b6e4c46a18c5..f05990fdc358 100644
--- a/pkgs/development/python-modules/dissect-volume/default.nix
+++ b/pkgs/development/python-modules/dissect-volume/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "dissect-volume";
-  version = "3.17";
+  version = "3.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.volume";
     tag = version;
-    hash = "sha256-z7DH96c0uxOOE71m+P+QGds7ZHm1/yyE2FTilZt1OdA=";
+    hash = "sha256-2ivRkA4OLFntS2CtnXIr+/sLlcDVpmz6eINbejeH/3s=";
   };
 
   build-system = [
