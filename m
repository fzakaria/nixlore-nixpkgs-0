From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-novaclient: 18.11.0 -> 18.12.0
Date: Wed, 25 Feb 2026 23:30:20 +0000
Message-ID: <494185.patch.3bf96fd6b463@nixpkgs.nixlore.dev>
In-Reply-To: <494185@nixpkgs.nixlore.dev>
References: <494185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494185/commits/3bf96fd6b46345e6955235ea93571a5fc046d539
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-novaclient/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-novaclient/default.nix b/pkgs/development/python-modules/python-novaclient/default.nix
index c45c8ea95b7a..24ce891c5d39 100644
--- a/pkgs/development/python-modules/python-novaclient/default.nix
+++ b/pkgs/development/python-modules/python-novaclient/default.nix
@@ -21,13 +21,13 @@
 
 buildPythonPackage rec {
   pname = "python-novaclient";
-  version = "18.11.0";
+  version = "18.12.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_novaclient";
     inherit version;
-    hash = "sha256-CjGuIHedTNFxuynB/k5rIrnH2Xx5Zw21FJu9+sA/V9w=";
+    hash = "sha256-6tPbKj3UOom7Wlb2L4c2Knbn75wBk4aZ/2waBg8Onqs=";
   };
 
   nativeBuildInputs = [
