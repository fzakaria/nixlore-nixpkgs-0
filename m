From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pybraendstofpriser: 2.3.1 -> 2.4.0
Date: Thu, 26 Nov 2026 14:38:11 +0000
Message-ID: <593661.patch.910cd43cbeb3@nixpkgs.nixlore.dev>
In-Reply-To: <593661@nixpkgs.nixlore.dev>
References: <593661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593661/commits/910cd43cbeb3f170812c01cfc1401aa2be0e9314
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pybraendstofpriser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybraendstofpriser/default.nix b/pkgs/development/python-modules/pybraendstofpriser/default.nix
index fe7cf9e6637f..a32085011e55 100644
--- a/pkgs/development/python-modules/pybraendstofpriser/default.nix
+++ b/pkgs/development/python-modules/pybraendstofpriser/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pybraendstofpriser";
-  version = "2.3.1";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MTrab";
     repo = "pybraendstofpriser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qS3qO7dnGkcTe9s21Ob4K1LicW0cbqJchtVvPAB7PfM=";
+    hash = "sha256-o3GeIOixPowxM0lCO914g8JYPQyT8OHlIfBq4YBS2Kw=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
