From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imgdiff: 1.7.1 -> 1.8.0
Date: Sat, 23 Aug 2025 18:27:39 +0000
Message-ID: <436259.patch.39afb4b3e0db@nixpkgs.nixlore.dev>
In-Reply-To: <436259@nixpkgs.nixlore.dev>
References: <436259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436259/commits/39afb4b3e0db55bd87534e06b9c2a29a1628bd49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imgdiff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imgdiff/default.nix b/pkgs/development/python-modules/imgdiff/default.nix
index 6a168c965d67..f9fbafb80535 100644
--- a/pkgs/development/python-modules/imgdiff/default.nix
+++ b/pkgs/development/python-modules/imgdiff/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "imgdiff";
-  version = "1.7.1";
+  version = "1.8.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "mgedmin";
     repo = "imgdiff";
     rev = version;
-    hash = "sha256-Y5nUnjihRpVVehhP1LUgfuJN5nCxEJu6P1w99Igpxjs=";
+    hash = "sha256-Ko2m6rLKUmRveHIeIylGWFXyDwlf3E7mkNHKxk7HBbA=";
   };
 
   propagatedBuildInputs = [ pillow ];
