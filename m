From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages craft-parts: 2.18.0 -> 2.19.0
Date: Mon, 04 Aug 2025 12:34:55 +0000
Message-ID: <430907.patch.8e9358267455@nixpkgs.nixlore.dev>
In-Reply-To: <430907@nixpkgs.nixlore.dev>
References: <430907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430907/commits/8e93582674554e0bf002faf8da986a0e970ab055
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/craft-parts/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/craft-parts/default.nix b/pkgs/development/python-modules/craft-parts/default.nix
index e46d7f55855f..cc5769fa57bd 100644
--- a/pkgs/development/python-modules/craft-parts/default.nix
+++ b/pkgs/development/python-modules/craft-parts/default.nix
@@ -17,6 +17,7 @@
   requests-mock,
   hypothesis,
   jsonschema,
+  lxml,
   git,
   squashfsTools,
   socat,
@@ -30,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "craft-parts";
-  version = "2.18.0";
+  version = "2.19.0";
 
   pyproject = true;
 
@@ -38,7 +39,7 @@ buildPythonPackage rec {
     owner = "canonical";
     repo = "craft-parts";
     tag = version;
-    hash = "sha256-mjmWB6kgQNY++aAb9Ql/1cISGqX1mivz62y0Sa65FwM=";
+    hash = "sha256-qzaQW+bKq+sDjRsDDY5oYQWMX50rEskgxyKwhLpFpt4=";
   };
 
   patches = [ ./bash-path.patch ];
@@ -52,6 +53,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    lxml
     overrides
     pydantic
     pyxdg
