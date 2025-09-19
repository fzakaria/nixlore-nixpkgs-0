From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.open-meteo: 0.3.2 -> 0.4.0
Date: Fri, 19 Sep 2025 10:49:09 +0000
Message-ID: <444301.patch.4c20cff10bb8@nixpkgs.nixlore.dev>
In-Reply-To: <444301@nixpkgs.nixlore.dev>
References: <444301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444301/commits/4c20cff10bb8cc2172e7dff0f0373aa682256c7d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/python-open-meteo/compare/v0.3.2...v0.4.0

Changelog: https://github.com/frenck/python-open-meteo/releases/tag/v0.4.0
---
 pkgs/development/python-modules/open-meteo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/open-meteo/default.nix b/pkgs/development/python-modules/open-meteo/default.nix
index cab5d956effd..e32a8e91bf51 100644
--- a/pkgs/development/python-modules/open-meteo/default.nix
+++ b/pkgs/development/python-modules/open-meteo/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "open-meteo";
-  version = "0.3.2";
+  version = "0.4.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.11";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "frenck";
     repo = "python-open-meteo";
     rev = "v${version}";
-    hash = "sha256-PddQyCCYbI9DjTvlJ4F3IQB6VichwcNhC04DJMULYZM=";
+    hash = "sha256-J106XeSglyqrFfP1ckbnDwfE7IikaNiBQ+m14PE2SBc=";
   };
 
   postPatch = ''
