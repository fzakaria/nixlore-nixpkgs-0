From: "Jan-Eric Ortgies" <janeric@ortgies.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halloy: 2025.2 -> 2025.6
Date: Wed, 16 Jul 2025 13:41:35 +0000
Message-ID: <425788.patch.440288a150ce@nixpkgs.nixlore.dev>
In-Reply-To: <425788@nixpkgs.nixlore.dev>
References: <425788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425788/commits/440288a150cef38a585f2cca012c8b64237d81d4
X-GitHub-Login: jortgies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/squidowl/halloy/blob/main/CHANGELOG.md#20256-2025-06-14
---
 pkgs/by-name/ha/halloy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 4c9f4dc3986a..7eb372712631 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -18,17 +18,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "halloy";
-  version = "2025.2";
+  version = "2025.6";
 
   src = fetchFromGitHub {
     owner = "squidowl";
     repo = "halloy";
     tag = version;
-    hash = "sha256-ijSUGiAowxSqYwH3OxSWiGvm99n88ETJxAFn5x4m/BE=";
+    hash = "sha256-a95PmVEx4j9euqh+z9MvzvwfmWCGydeZjDCfYLOM4tI=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-j4lx3sSQZ7BKl+d5nFJQkMhgQWjn0xkNNCWMlbKLwVQ=";
+  cargoHash = "sha256-oModd2SHgvTrCieGrH+30YKwe88xthCE2aeGT2g/+1E=";
 
   nativeBuildInputs = [
     copyDesktopItems
