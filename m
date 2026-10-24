From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.recipe-scrapers: 15.12.0 -> 15.13.0
Date: Sat, 24 Oct 2026 06:17:47 +0000
Message-ID: <578180.patch.8702a6b7e746@nixpkgs.nixlore.dev>
In-Reply-To: <578180@nixpkgs.nixlore.dev>
References: <578180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578180/commits/8702a6b7e74619ce97e7ee339fc3b8fa39e845f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/recipe-scrapers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/recipe-scrapers/default.nix b/pkgs/development/python-modules/recipe-scrapers/default.nix
index 49ecd924a733..97ecacf77b42 100644
--- a/pkgs/development/python-modules/recipe-scrapers/default.nix
+++ b/pkgs/development/python-modules/recipe-scrapers/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "recipe-scrapers";
-  version = "15.12.0";
+  version = "15.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hhursev";
     repo = "recipe-scrapers";
     tag = finalAttrs.version;
-    hash = "sha256-ME5/I2qnuTalgsiI34hQ45AyFqfol6dfLnc/S9vJ6tc=";
+    hash = "sha256-ysoOAhp6sFIn81MmEZth1cuxhyb64p6odOYzY27p6qI=";
   };
 
   build-system = [ setuptools ];
