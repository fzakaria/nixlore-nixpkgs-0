From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.3.30 -> 2.3.31
Date: Sat, 21 Nov 2026 22:00:13 +0000
Message-ID: <591495.patch.90711b705d30@nixpkgs.nixlore.dev>
In-Reply-To: <591495@nixpkgs.nixlore.dev>
References: <591495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591495/commits/90711b705d30e648fd17198105d1c333d38797da
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.3.30...2.3.31

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.3.31
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 57181bac91b1..2e5a1e8ee92b 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.3.30";
+  version = "2.3.31";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-0WsDL6BQZB8Hyzj5oxtfsF1Jxt2HP/jo6UNUGbcNoZs=";
+    hash = "sha256-IEzk4FUD4KfjwPyvdAsbTUpy4UeKeO2YH8RhKcg6H2Q=";
   };
 
   build-system = [
