From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.safehttpx: 0.1.6 -> 0.1.7
Date: Sat, 25 Oct 2025 06:31:24 +0000
Message-ID: <455467.patch.0397f9fae241@nixpkgs.nixlore.dev>
In-Reply-To: <455467@nixpkgs.nixlore.dev>
References: <455467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455467/commits/0397f9fae241cf4e2068baf74c363c68d93df4b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safehttpx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/safehttpx/default.nix b/pkgs/development/python-modules/safehttpx/default.nix
index d7a9fd27b514..95614467399f 100644
--- a/pkgs/development/python-modules/safehttpx/default.nix
+++ b/pkgs/development/python-modules/safehttpx/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "safehttpx";
-  version = "0.1.6";
+  version = "0.1.7";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-s1a/yCzuOiTDlblKLb6rvtYK/xql+jtf6XxPJFbrzkI=";
+    hash = "sha256-2yAcCXjEHt24u0gPPu5Z3WcwT92RZGA16dmnIASanSM=";
   };
 
   build-system = [
