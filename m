From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.motionblinds: 0.6.30 -> 0.6.31
Date: Mon, 26 Oct 2026 14:00:58 +0000
Message-ID: <579236.patch.0e70d7ba4c06@nixpkgs.nixlore.dev>
In-Reply-To: <579236@nixpkgs.nixlore.dev>
References: <579236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579236/commits/0e70d7ba4c06d561a159c5dc949b5057d0b4ffab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/starkillerOG/motion-blinds/compare/0.6.30...0.6.31

Changelog: https://github.com/starkillerOG/motion-blinds/releases/tag/0.6.31
---
 pkgs/development/python-modules/motionblinds/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/motionblinds/default.nix b/pkgs/development/python-modules/motionblinds/default.nix
index 378f761a17df..e4782e18ba8a 100644
--- a/pkgs/development/python-modules/motionblinds/default.nix
+++ b/pkgs/development/python-modules/motionblinds/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "motionblinds";
-  version = "0.6.30";
+  version = "0.6.31";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starkillerOG";
     repo = "motion-blinds";
     tag = version;
-    hash = "sha256-xV9od7xTKBBE4f4Mqg57Mp0MXO8/lG+bBKzG+jv6gf4=";
+    hash = "sha256-gYyPHdOFGWMlXsB0+vBYnAqmEzeHRSKcVtNpedmo0xE=";
   };
 
   build-system = [ setuptools ];
