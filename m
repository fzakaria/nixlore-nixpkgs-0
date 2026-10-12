From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupytext: 1.19.5 -> 1.19.6
Date: Mon, 12 Oct 2026 13:00:28 +0000
Message-ID: <573186.patch.999c7d091d2b@nixpkgs.nixlore.dev>
In-Reply-To: <573186@nixpkgs.nixlore.dev>
References: <573186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573186/commits/999c7d091d2b08d6776f512114a206f40a200676
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupytext/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
index 4d8e4bfc144d..d5b98e95b5eb 100644
--- a/pkgs/development/python-modules/jupytext/default.nix
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupytext";
-  version = "1.19.5";
+  version = "1.19.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mwouts";
     repo = "jupytext";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+rNSp0CKW0ZTj8szwSJniCmBYuzGatVWo097jFWBkmI=";
+    hash = "sha256-Zu06i29qOW6cRu966Q3D7uGoLyO0yQEetzrLOrwOmKc=";
   };
 
   postPatch = ''
@@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
   offlineCache = yarn-berry_3.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
     sourceRoot = "${finalAttrs.src.name}/jupyterlab";
-    hash = "sha256-jyo7hbCYntZtpecK8cCoDOSgWT4xA+MaJu+e3N+aHUU=";
+    hash = "sha256-YXf4GJhftRdGJTtohAz/S2j0y1pufJGVTeFCvW3ZLc4=";
   };
 
   env.HATCH_BUILD_HOOKS_ENABLE = true;
