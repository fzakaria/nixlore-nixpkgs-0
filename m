From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.homelink-integration-api: 0.0.5 -> 0.1.0
Date: Fri, 11 Sep 2026 00:37:07 +0000
Message-ID: <562048.patch.7bf0ef0444bf@nixpkgs.nixlore.dev>
In-Reply-To: <562048@nixpkgs.nixlore.dev>
References: <562048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562048/commits/7bf0ef0444bfa58e3e7fb381a3f3cfa59732cdf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/homelink-integration-api/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/homelink-integration-api/default.nix b/pkgs/development/python-modules/homelink-integration-api/default.nix
index 7520626d967f..d17be307d4b8 100644
--- a/pkgs/development/python-modules/homelink-integration-api/default.nix
+++ b/pkgs/development/python-modules/homelink-integration-api/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "homelink-integration-api";
-  version = "0.0.5";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Gentex-Corporation";
     repo = "homelink-integration-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N46c7SgEUQUs2UlNVjcCLpNBpUNI4WPDydl3gB+jmag=";
+    hash = "sha256-2nRljWhCiO0oBuyn+d7tnxmb4WFWHIwaHSEBCeQ7nOg=";
   };
 
   build-system = [ setuptools ];
