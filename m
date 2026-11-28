From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plugwise: 1.17.0 -> 1.18.0
Date: Sat, 28 Nov 2026 09:12:53 +0000
Message-ID: <594516.patch.c9ab760fa949@nixpkgs.nixlore.dev>
In-Reply-To: <594516@nixpkgs.nixlore.dev>
References: <594516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594516/commits/c9ab760fa94912e75dd2bf6e7ddc1a09ddd0a3a1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/plugwise/python-plugwise/compare/v1.17.0...v1.18.0

Changelog: https://github.com/plugwise/python-plugwise/releases/tag/v1.18.0
---
 pkgs/development/python-modules/plugwise/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plugwise/default.nix b/pkgs/development/python-modules/plugwise/default.nix
index 680e577023b0..9c9beeb7a860 100644
--- a/pkgs/development/python-modules/plugwise/default.nix
+++ b/pkgs/development/python-modules/plugwise/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plugwise";
-  version = "1.17.0";
+  version = "1.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plugwise";
     repo = "python-plugwise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WbByJFtDji5qswlulIKR+9zV9IRFzFKwBOallK+bZM0=";
+    hash = "sha256-RRlVfvAQLXPbf1jDxzj04GOEvsCLv4dqU/+d2wAbS90=";
   };
 
   postPatch = ''
