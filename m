From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dm-control: 1.0.46 -> 1.0.47
Date: Wed, 23 Sep 2026 08:49:17 +0000
Message-ID: <566120.patch.08e16b6ada5c@nixpkgs.nixlore.dev>
In-Reply-To: <566120@nixpkgs.nixlore.dev>
References: <566120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566120/commits/08e16b6ada5c0faed2e259c7edfa4d9e924ffcbf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/dm_control/compare/v1.0.46...v1.0.47

Changelog: https://github.com/google-deepmind/dm_control/releases/tag/v1.0.47
---
 pkgs/development/python-modules/dm-control/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dm-control/default.nix b/pkgs/development/python-modules/dm-control/default.nix
index 53e9b21432e2..31c88d98140b 100644
--- a/pkgs/development/python-modules/dm-control/default.nix
+++ b/pkgs/development/python-modules/dm-control/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dm-control";
-  version = "1.0.46";
+  version = "1.0.47";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google-deepmind";
     repo = "dm_control";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z0Li4o6w0PjFgZ2qESxakUE7Ufaijlo084YlP3/m9Yo=";
+    hash = "sha256-EncReLuIT4WClcsfi5K/KWFw9o5RLywJ15CCTlNgwXg=";
   };
 
   build-system = [
