From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-glanceclient: 4.9.0 -> 4.10.0
Date: Fri, 29 Aug 2025 12:52:49 +0000
Message-ID: <438250.patch.329c086afdc3@nixpkgs.nixlore.dev>
In-Reply-To: <438250@nixpkgs.nixlore.dev>
References: <438250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438250/commits/329c086afdc3d269673a726125905604cac4eff7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-glanceclient/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
index dbbb4e8294c8..aa134b766652 100644
--- a/pkgs/development/python-modules/python-glanceclient/default.nix
+++ b/pkgs/development/python-modules/python-glanceclient/default.nix
@@ -21,7 +21,7 @@
 }:
 let
   pname = "python-glanceclient";
-  version = "4.9.0";
+  version = "4.10.0";
 
   disabledTests = [
     # Skip tests which require networking.
@@ -51,7 +51,7 @@ buildPythonPackage {
   src = fetchPypi {
     pname = "python_glanceclient";
     inherit version;
-    hash = "sha256-+PANkCIO8wtLFgV64MfELMKdhHIcBntoVNU50sXdsVQ=";
+    hash = "sha256-/2wtQqF2fFz6PNHSKjcy04qxE9RxrSLE7mShvTlBsQM=";
   };
 
   postPatch = ''
