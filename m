From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-garmin: 0.1.37 -> 0.1.47
Date: Thu, 17 Sep 2026 20:57:30 +0000
Message-ID: <564338.patch.37a3b91adc8e@nixpkgs.nixlore.dev>
In-Reply-To: <564338@nixpkgs.nixlore.dev>
References: <564338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564338/commits/37a3b91adc8e96eed46d5dab8e3d75cad351fd03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ha-garmin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-garmin/default.nix b/pkgs/development/python-modules/ha-garmin/default.nix
index 2e97b35f48c0..83e4532ed1b4 100644
--- a/pkgs/development/python-modules/ha-garmin/default.nix
+++ b/pkgs/development/python-modules/ha-garmin/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-garmin";
-  version = "0.1.37";
+  version = "0.1.47";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "ha-garmin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MNFy6nwEaENQ8+IP5vWprUUzrGLnb3Oh1X9VUGI0DIM=";
+    hash = "sha256-ojMsc6NW2XsWi6++htEdLn8sPPq7xyBkJNaIDPDH0Nw=";
   };
 
   build-system = [ setuptools ];
