From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipynbname: 2024.1.0.0 -> 2025.8.0.0
Date: Sun, 24 Aug 2025 10:55:54 +0000
Message-ID: <436440.patch.a19a9a52f030@nixpkgs.nixlore.dev>
In-Reply-To: <436440@nixpkgs.nixlore.dev>
References: <436440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436440/commits/a19a9a52f0300da6ffde119ad0fabc863a0fcf53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipynbname/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipynbname/default.nix b/pkgs/development/python-modules/ipynbname/default.nix
index 24e8f7393098..88022b4e5622 100644
--- a/pkgs/development/python-modules/ipynbname/default.nix
+++ b/pkgs/development/python-modules/ipynbname/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "ipynbname";
-  version = "2024.1.0.0";
+  version = "2025.8.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-HTxpze6Kl4FPRWpyBOnMGVtLu0ueRcvnV3lrFiST9gY=";
+    hash = "sha256-3Mg2fGTEqfC6pqzqPlCf1mlr9dgcmrzrOG4q1u/KyTU=";
   };
 
   build-system = [ setuptools ];
