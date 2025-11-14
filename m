From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cmudict: 1.1.1 -> 1.1.2
Date: Fri, 14 Nov 2025 18:08:44 +0000
Message-ID: <461658.patch.bdc96f36006b@nixpkgs.nixlore.dev>
In-Reply-To: <461658@nixpkgs.nixlore.dev>
References: <461658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461658/commits/bdc96f36006bb2f4331ac27e2e31d2233b667885
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmudict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cmudict/default.nix b/pkgs/development/python-modules/cmudict/default.nix
index 552bc26e63e4..b75eb3e66209 100644
--- a/pkgs/development/python-modules/cmudict/default.nix
+++ b/pkgs/development/python-modules/cmudict/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "cmudict";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-I8ORTIVGX2p9JtLYl0+jQd17ySTR/6UBtBQGuTaSPbE=";
+    hash = "sha256-IhZd73NPGpwZHKFowGbX6lgsi42nkNo+g0TpZeJkfbg=";
   };
 
   build-system = [
