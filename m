From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sunpy: fix url
Date: Thu, 19 Feb 2026 07:52:44 +0000
Message-ID: <492002.patch.5e659fd6e513@nixpkgs.nixlore.dev>
In-Reply-To: <492002@nixpkgs.nixlore.dev>
References: <492002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492002/commits/5e659fd6e51353e1f31892b447b5adacf5d17882
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sunpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
index 53e83a5e27e8..b28502734bd4 100644
--- a/pkgs/development/python-modules/sunpy/default.nix
+++ b/pkgs/development/python-modules/sunpy/default.nix
@@ -212,7 +212,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python for Solar Physics";
     homepage = "https://sunpy.org";
-    downloadPage = "github.com/sunpy/sunpy";
+    downloadPage = "https://github.com/sunpy/sunpy";
     changelog = "https://docs.sunpy.org/en/stable/whatsnew/changelog.html";
     license = lib.licenses.bsd2;
     maintainers = [ ];
