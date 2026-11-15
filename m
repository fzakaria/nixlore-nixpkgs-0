From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aemet-opendata: 0.6.4 -> 0.6.5
Date: Sun, 15 Nov 2026 16:44:01 +0000
Message-ID: <588662.patch.3d3a28736901@nixpkgs.nixlore.dev>
In-Reply-To: <588662@nixpkgs.nixlore.dev>
References: <588662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588662/commits/3d3a28736901be72d2bb070edf83a6cc7c142c79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aemet-opendata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aemet-opendata/default.nix b/pkgs/development/python-modules/aemet-opendata/default.nix
index 2ef3e4997a97..a6b7903c4cc5 100644
--- a/pkgs/development/python-modules/aemet-opendata/default.nix
+++ b/pkgs/development/python-modules/aemet-opendata/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "aemet-opendata";
-  version = "0.6.4";
+  version = "0.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Noltari";
     repo = "AEMET-OpenData";
     tag = version;
-    hash = "sha256-xxpB5JFPkTwd7dxba9pXRvcont/i3wXBdJh5NfLnZTM=";
+    hash = "sha256-zLrvPoMPq6wYGzVPWn+z8FPMg+37cDWzY42U+XQC7O0=";
   };
 
   build-system = [ setuptools ];
