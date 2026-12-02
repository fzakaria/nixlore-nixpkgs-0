From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.galois: 0.4.11 -> 0.4.12
Date: Wed, 02 Dec 2026 12:32:07 +0000
Message-ID: <596584.patch.f5559612d76d@nixpkgs.nixlore.dev>
In-Reply-To: <596584@nixpkgs.nixlore.dev>
References: <596584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596584/commits/f5559612d76d0383d64e7ceb54e441bb811835ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/galois/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/galois/default.nix b/pkgs/development/python-modules/galois/default.nix
index 4ab8a308a2cd..548553c72b73 100644
--- a/pkgs/development/python-modules/galois/default.nix
+++ b/pkgs/development/python-modules/galois/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "galois";
-  version = "0.4.11";
+  version = "0.4.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mhostetter";
     repo = "galois";
     tag = "v${version}";
-    hash = "sha256-iTxPsuWmaQ4L19ND0UeRLKrdM++M8UnT3I06z+E8jjc=";
+    hash = "sha256-52JzdKBbPDhrCG826k38EeWBdEs6T1BI+M8zGqvePP8=";
   };
 
   pythonRelaxDeps = [
