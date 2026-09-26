From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/58] python3Packages.cartopy: correct license to BSD-3-Clause
Date: Sat, 26 Sep 2026 23:29:13 +0000
Message-ID: <567277.patch.42dfa39dac00@nixpkgs.nixlore.dev>
In-Reply-To: <567277@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277/commits/42dfa39dac00f7554b197ed40e7ef1c62d235392
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cartopy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
index 5af5274ce5a3..7eea1dea3d59 100644
--- a/pkgs/development/python-modules/cartopy/default.nix
+++ b/pkgs/development/python-modules/cartopy/default.nix
@@ -106,7 +106,7 @@ buildPythonPackage (finalAttrs: {
     description = "Process geospatial data to create maps and perform analyses";
     homepage = "https://scitools.org.uk/cartopy/docs/latest/";
     changelog = "https://github.com/SciTools/cartopy/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.lgpl3Plus;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
     teams = [ lib.teams.geospatial ];
     mainProgram = "feature_download";
