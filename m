From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.surt: re-enable tests
Date: Sun, 30 Aug 2026 10:44:48 +0000
Message-ID: <557975.patch.c06b2f1913d6@nixpkgs.nixlore.dev>
In-Reply-To: <557975@nixpkgs.nixlore.dev>
References: <557975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557975/commits/c06b2f1913d60612e602d47ebf76c835683c0487
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/surt/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/surt/default.nix b/pkgs/development/python-modules/surt/default.nix
index 30c4455f7f12..19d06dec9a38 100644
--- a/pkgs/development/python-modules/surt/default.nix
+++ b/pkgs/development/python-modules/surt/default.nix
@@ -35,12 +35,6 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "surt" ];
 
-  disabledTests = [
-    # Tests want to download Public Suffix List
-    "test_getPublicPrefix"
-    "test_getPublicSuffix"
-  ];
-
   meta = {
     description = "Sort-friendly URI Reordering Transform (SURT) python module";
     homepage = "https://github.com/internetarchive/surt";
