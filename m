From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.test-results-parser: 0.5.4 -> 0.6.1
Date: Mon, 17 Nov 2025 06:05:56 +0000
Message-ID: <462484.patch.e6a6669b4c2d@nixpkgs.nixlore.dev>
In-Reply-To: <462484@nixpkgs.nixlore.dev>
References: <462484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462484/commits/e6a6669b4c2da2fe4854f8cbc11884a2b2133d0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/test-results-parser/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/test-results-parser/default.nix b/pkgs/development/python-modules/test-results-parser/default.nix
index f7c064af89af..9b280b501c3c 100644
--- a/pkgs/development/python-modules/test-results-parser/default.nix
+++ b/pkgs/development/python-modules/test-results-parser/default.nix
@@ -8,18 +8,18 @@
 
 buildPythonPackage rec {
   pname = "test-results-parser";
-  version = "0.5.4";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "test_results_parser";
-    hash = "sha256-L7/YCaLB90Y2AUaAm23zBpDJkkY9fUPnsf7THBp8FbQ=";
+    hash = "sha256-Xqktx66EvYnpw/w3UxfYXJgfnROcPMobCv4W2W405/Y=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-v82SRGqdcwyaRYpQhDETA/UZYSGD+FBZpysU7zfulrM=";
+    hash = "sha256-xnX9YwRHo5vFcF4HDj9K/hLV88ZB0UZdpx8RdA+EmrU=";
   };
 
   nativeBuildInputs = with rustPlatform; [
