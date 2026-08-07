From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.luma-core: 2.5.3 -> 2.6.0
Date: Fri, 07 Aug 2026 23:07:08 +0000
Message-ID: <550337.patch.efb40afc0156@nixpkgs.nixlore.dev>
In-Reply-To: <550337@nixpkgs.nixlore.dev>
References: <550337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550337/commits/efb40afc01562f1c7cab15eac1c016e136dce9c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/luma-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/luma-core/default.nix b/pkgs/development/python-modules/luma-core/default.nix
index 845f7d21f53d..eab1e48e2434 100644
--- a/pkgs/development/python-modules/luma-core/default.nix
+++ b/pkgs/development/python-modules/luma-core/default.nix
@@ -12,12 +12,12 @@
 }:
 buildPythonPackage rec {
   pname = "luma-core";
-  version = "2.5.3";
+  version = "2.6.0";
 
   src = fetchPypi {
     pname = "luma_core";
     inherit version;
-    hash = "sha256-7PscEvwy+O5s/w9hOASyYJOHwXVH9znQAmSfLm1W7C8=";
+    hash = "sha256-PdtnP5aZoUjTzP7imFRRsB3dS06ma2WpZkzjaAbPQRw=";
   };
 
   build-system = [ setuptools ];
