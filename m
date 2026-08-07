From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.solaredge-web: 0.3.0 -> 0.3.1
Date: Fri, 07 Aug 2026 20:59:32 +0000
Message-ID: <550308.patch.ea6abbe51eec@nixpkgs.nixlore.dev>
In-Reply-To: <550308@nixpkgs.nixlore.dev>
References: <550308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550308/commits/ea6abbe51eec9be0eb1c50390426988dbec1b35a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Solarlibs/solaredge-web/compare/v0.3.0...v0.3.1

Changelog: https://github.com/Solarlibs/solaredge-web/releases/tag/v0.3.1
---
 pkgs/development/python-modules/solaredge-web/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/solaredge-web/default.nix b/pkgs/development/python-modules/solaredge-web/default.nix
index 96451018d3f1..397521b6a0cc 100644
--- a/pkgs/development/python-modules/solaredge-web/default.nix
+++ b/pkgs/development/python-modules/solaredge-web/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "solaredge-web";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Solarlibs";
     repo = "solaredge-web";
     tag = "v${version}";
-    hash = "sha256-ptvONjdNBgdFWgxV2cRyfpa3rdvHjgTndhbmDzOfUZA=";
+    hash = "sha256-nhsY1/9ohT4CNLbDymNxSHex9AgeyZg+/Qka+L7vF3U=";
   };
 
   build-system = [ setuptools ];
