From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.timg: 1.1.6 -> 1.2.0
Date: Sat, 01 Aug 2026 10:36:19 +0000
Message-ID: <548040.patch.42df73013feb@nixpkgs.nixlore.dev>
In-Reply-To: <548040@nixpkgs.nixlore.dev>
References: <548040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548040/commits/42df73013feb18e5f07c8e390111ceb1a749b739
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/timg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/timg/default.nix b/pkgs/development/python-modules/timg/default.nix
index 7e8a3c208846..7211fe7e9a5d 100644
--- a/pkgs/development/python-modules/timg/default.nix
+++ b/pkgs/development/python-modules/timg/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "timg";
-  version = "1.1.6";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-k42TmsNQIwD3ueParfXaD4jFuG/eWILXO0Op0Ci9S/0=";
+    hash = "sha256-wmfbimnGQZzjAhCAwd1DFQzdCf9V7lTCuMF65eDkd8E=";
   };
 
   build-system = [
