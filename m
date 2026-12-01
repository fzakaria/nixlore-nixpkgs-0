From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynina: 1.0.4 -> 1.0.5
Date: Tue, 01 Dec 2026 21:16:23 +0000
Message-ID: <596284.patch.7bc93160369a@nixpkgs.nixlore.dev>
In-Reply-To: <596284@nixpkgs.nixlore.dev>
References: <596284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596284/commits/7bc93160369ab57746a0fab9f73314aa19b3a212
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynina/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynina/default.nix b/pkgs/development/python-modules/pynina/default.nix
index e15dd22ea670..ce394037fc69 100644
--- a/pkgs/development/python-modules/pynina/default.nix
+++ b/pkgs/development/python-modules/pynina/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pynina";
-  version = "1.0.4";
+  version = "1.0.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-c9J9g6oCxR7YdeGekO2fjTO/WMunPZ6rA9sX8YEpIrM=";
+    hash = "sha256-GvFilu+HKO9P7kex/tow73/2uxehFOInnTSRLYs1vIw=";
   };
 
   postPatch = ''
