From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysfcgal: fix changelog url
Date: Mon, 27 Apr 2026 21:14:24 +0000
Message-ID: <514201.patch.0a2b94480f11@nixpkgs.nixlore.dev>
In-Reply-To: <514201@nixpkgs.nixlore.dev>
References: <514201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514201/commits/0a2b94480f115d49aaa648fdf20f2fce05f48de9
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysfcgal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysfcgal/default.nix b/pkgs/development/python-modules/pysfcgal/default.nix
index ac619c48eb1b..bedaa41c8f97 100644
--- a/pkgs/development/python-modules/pysfcgal/default.nix
+++ b/pkgs/development/python-modules/pysfcgal/default.nix
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python wrapper for SFCGAL";
     homepage = "https://gitlab.com/sfcgal/pysfcgal";
-    changelog = "https://gitlab.com/sfcgal/pysfcgal/-/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://gitlab.com/sfcgal/pysfcgal/-/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
     teams = with lib.teams; [
       geospatial
