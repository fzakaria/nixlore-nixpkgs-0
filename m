From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.svgdigitizer: relax pillow dependency
Date: Sun, 15 Nov 2026 19:20:16 +0000
Message-ID: <588709.patch.a881a57207db@nixpkgs.nixlore.dev>
In-Reply-To: <588709@nixpkgs.nixlore.dev>
References: <588709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588709/commits/a881a57207db18c6573b77c17d8d5fb884634d38
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/echemdb/svgdigitizer/pull/331
- https://github.com/echemdb/svgdigitizer/issue/330
---
 pkgs/development/python-modules/svgdigitizer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
index a1715324a45b..978abd15e12a 100644
--- a/pkgs/development/python-modules/svgdigitizer/default.nix
+++ b/pkgs/development/python-modules/svgdigitizer/default.nix
@@ -45,6 +45,8 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     # https://github.com/echemdb/svgdigitizer/issues/298
     "astropy"
+    # Can be removed once https://github.com/echemdb/svgdigitizer/pull/331 is released
+    "pillow"
   ];
 
   dependencies = [
