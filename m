From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tskit: 1.0.3 -> 1.0.4
Date: Sun, 01 Nov 2026 17:53:18 +0000
Message-ID: <581855.patch.b3606831b121@nixpkgs.nixlore.dev>
In-Reply-To: <581855@nixpkgs.nixlore.dev>
References: <581855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581855/commits/b3606831b121f3b2da15d7b2263a20235e0479d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tskit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tskit/default.nix b/pkgs/development/python-modules/tskit/default.nix
index 94e2b8705c59..a7482cfd93c6 100644
--- a/pkgs/development/python-modules/tskit/default.nix
+++ b/pkgs/development/python-modules/tskit/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "tskit";
-  version = "1.0.3";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ijBbO89BRWiL4Xli9uoqwgqmXbRA7QwCtJ+bSjwAg2s=";
+    hash = "sha256-d1iYUMwfaeqQR5StRo/KpRkL4J2HMCKSBleAFt0V6oQ=";
   };
 
   postPatch = ''
