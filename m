From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] python3Packages.backports-entry-points-selectable: fix changelog
Date: Sun, 03 May 2026 09:51:10 +0000
Message-ID: <516067.patch.e03ce9a4ba52@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/e03ce9a4ba5264b2ac954dd0d0128e936c1d23a5
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

new file name
---
 .../backports-entry-points-selectable/default.nix               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/backports-entry-points-selectable/default.nix b/pkgs/development/python-modules/backports-entry-points-selectable/default.nix
index 2f561f4ef4df..93b09204b51c 100644
--- a/pkgs/development/python-modules/backports-entry-points-selectable/default.nix
+++ b/pkgs/development/python-modules/backports-entry-points-selectable/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   pythonNamespaces = [ "backports" ];
 
   meta = {
-    changelog = "https://github.com/jaraco/backports.entry_points_selectable/blob/v${version}/CHANGES.rst";
+    changelog = "https://github.com/jaraco/backports.entry_points_selectable/blob/v${version}/NEWS.rst";
     description = "Compatibility shim providing selectable entry points for older implementations";
     homepage = "https://github.com/jaraco/backports.entry_points_selectable";
     license = lib.licenses.mit;
