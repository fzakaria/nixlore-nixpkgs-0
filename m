From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octavePackages.miscellaneous: 1.3.2 -> 1.3.3
Date: Mon, 25 May 2026 15:45:30 +0000
Message-ID: <524066.patch.022d82147ee8@nixpkgs.nixlore.dev>
In-Reply-To: <524066@nixpkgs.nixlore.dev>
References: <524066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524066/commits/022d82147ee89bdcbd51e713dc8f16fb150cfaa0
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/miscellaneous/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/miscellaneous/default.nix b/pkgs/development/octave-modules/miscellaneous/default.nix
index 3fb837be1443..156dbfbb40e9 100644
--- a/pkgs/development/octave-modules/miscellaneous/default.nix
+++ b/pkgs/development/octave-modules/miscellaneous/default.nix
@@ -12,13 +12,13 @@
 
 buildOctavePackage rec {
   pname = "miscellaneous";
-  version = "1.3.2";
+  version = "1.3.3";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "octave-miscellaneous";
     tag = "release-${version}";
-    sha256 = "sha256-IF5kBd7RD2+gooRTNtv2XDPJcpIZlsu8QXlO3f3nD/Q=";
+    sha256 = "sha256-LuqRQefT2Z73113C18YSNvd9OBSr8GFBVVRZw/ucB7k=";
   };
 
   nativeBuildInputs = [
