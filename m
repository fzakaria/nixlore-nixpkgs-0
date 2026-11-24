From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adwsteamgtk: 0.9.1 -> 0.9.2
Date: Tue, 24 Nov 2026 08:44:04 +0000
Message-ID: <592484.patch.3f538073c5e2@nixpkgs.nixlore.dev>
In-Reply-To: <592484@nixpkgs.nixlore.dev>
References: <592484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592484/commits/3f538073c5e2c47d69c829c17f731fdcabe731dc
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Foldex/AdwSteamGtk/compare/v0.9.1...v0.9.2
---
 pkgs/by-name/ad/adwsteamgtk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adwsteamgtk/package.nix b/pkgs/by-name/ad/adwsteamgtk/package.nix
index 461fd60fe56a..aed528813790 100644
--- a/pkgs/by-name/ad/adwsteamgtk/package.nix
+++ b/pkgs/by-name/ad/adwsteamgtk/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "adwsteamgtk";
-  version = "0.9.1";
+  version = "0.9.2";
   # built with meson, not a python format
   pyproject = false;
 
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "Foldex";
     repo = "AdwSteamGtk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ICDagK/vklptnn9NjVMNLkflfwKxlyeWfMqp/pvZLTE=";
+    hash = "sha256-2Pg4dYhYucGsWKK58kdYCHCY8WbicgGyTp1p6w1IcmU=";
   };
 
   buildInputs = [
