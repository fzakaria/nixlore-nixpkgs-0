From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.rtfde: 0.1.2.1 -> 0.1.2.2
Date: Sun, 14 Dec 2025 15:39:48 +0000
Message-ID: <470771.patch.725d2fec79e7@nixpkgs.nixlore.dev>
In-Reply-To: <470771@nixpkgs.nixlore.dev>
References: <470771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470771/commits/725d2fec79e716531da599204a9cb31b007c53a4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/seamustuohy/RTFDE/compare/0.1.2.1...0.1.2.2

Changelog: https://github.com/seamustuohy/RTFDE/releases/tag/0.1.2.2
---
 pkgs/development/python-modules/rtfde/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rtfde/default.nix b/pkgs/development/python-modules/rtfde/default.nix
index c94aef02ba88..63733910ff01 100644
--- a/pkgs/development/python-modules/rtfde/default.nix
+++ b/pkgs/development/python-modules/rtfde/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "rtfde";
-  version = "0.1.2.1";
+  version = "0.1.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "seamustuohy";
     repo = "RTFDE";
     tag = version;
-    hash = "sha256-dtPWgtOYpGaNRmIE7WNGJd/GWB2hQXsFJDDSHIcIjY4=";
+    hash = "sha256-1yjxp6N07I9kwFRtgsLo9UPSG4FU+ic1tNm6U/xWk74=";
   };
 
   build-system = [ setuptools ];
