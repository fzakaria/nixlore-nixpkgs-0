From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyswitchbot: 3.1.0 -> 3.8.1
Date: Fri, 13 Nov 2026 20:48:07 +0000
Message-ID: <587835.patch.12d1f56706ba@nixpkgs.nixlore.dev>
In-Reply-To: <587835@nixpkgs.nixlore.dev>
References: <587835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587835/commits/12d1f56706baa47988dc3880bdc8ff54f0b676f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sblibs/pySwitchbot/compare/3.1.0...3.8.1

Changelog: https://github.com/sblibs/pySwitchbot/releases/tag/3.8.1
---
 pkgs/development/python-modules/pyswitchbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyswitchbot/default.nix b/pkgs/development/python-modules/pyswitchbot/default.nix
index e13ecce961fc..756bf7074694 100644
--- a/pkgs/development/python-modules/pyswitchbot/default.nix
+++ b/pkgs/development/python-modules/pyswitchbot/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyswitchbot";
-  version = "3.1.0";
+  version = "3.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sblibs";
     repo = "pySwitchbot";
     tag = finalAttrs.version;
-    hash = "sha256-CpSdniWAtyXO03Ti7/Z3cwA1XVN1lfk4mbmjlAvzeMQ=";
+    hash = "sha256-DjB7vYFwZNfvz0HQRiPBA7et1ohAflBvbDogL3ns8jA=";
   };
 
   build-system = [ poetry-core ];
