From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skyfield: 1.54 -> 1.55
Date: Sun, 09 Aug 2026 02:49:03 +0000
Message-ID: <550677.patch.5e4d71e2677f@nixpkgs.nixlore.dev>
In-Reply-To: <550677@nixpkgs.nixlore.dev>
References: <550677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550677/commits/5e4d71e2677fb5e32b2870b3b44927ef983df17f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skyfield/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/skyfield/default.nix b/pkgs/development/python-modules/skyfield/default.nix
index 941829ea8734..d51589b98cfd 100644
--- a/pkgs/development/python-modules/skyfield/default.nix
+++ b/pkgs/development/python-modules/skyfield/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "skyfield";
-  version = "1.54";
+  version = "1.55";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "skyfielders";
     repo = "python-skyfield";
     rev = version;
-    hash = "sha256-oZEmc8BVqs3eSaqrjyR/wQu1WTLv4A0a/dpEZduCXqk=";
+    hash = "sha256-i+R5Zq4hRf1Nl0LkpiS57TLTyLFaL+qsv8IaNtLuBpQ=";
   };
 
   # Fix broken tests on "exotic" platforms.
