From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.recipe-scrapers: 15.13.0 -> 15.14.0
Date: Mon, 16 Nov 2026 14:53:12 +0000
Message-ID: <589054.patch.3379b7cc04a1@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/3379b7cc04a17c4a8d76948a9fa925d445bbf76b
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/recipe-scrapers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/recipe-scrapers/default.nix b/pkgs/development/python-modules/recipe-scrapers/default.nix
index 97ecacf77b42..bdff16b3f636 100644
--- a/pkgs/development/python-modules/recipe-scrapers/default.nix
+++ b/pkgs/development/python-modules/recipe-scrapers/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "recipe-scrapers";
-  version = "15.13.0";
+  version = "15.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hhursev";
     repo = "recipe-scrapers";
     tag = finalAttrs.version;
-    hash = "sha256-ysoOAhp6sFIn81MmEZth1cuxhyb64p6odOYzY27p6qI=";
+    hash = "sha256-vnV+zWHIUIVzOEj0dK6SZt0+9+kUngbjFFW9aiy5MqA=";
   };
 
   build-system = [ setuptools ];
