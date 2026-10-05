From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywiim: fix extra `v` in changelog url
Date: Mon, 05 Oct 2026 13:21:50 +0000
Message-ID: <570512.patch.d5971a479996@nixpkgs.nixlore.dev>
In-Reply-To: <570512@nixpkgs.nixlore.dev>
References: <570512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570512/commits/d5971a479996b8e3d83263fef72e41f37f468e15
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywiim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pywiim/default.nix b/pkgs/development/python-modules/pywiim/default.nix
index feeebe007f26..0cefa61ef3b8 100644
--- a/pkgs/development/python-modules/pywiim/default.nix
+++ b/pkgs/development/python-modules/pywiim/default.nix
@@ -66,7 +66,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "pywiim" ];
 
   meta = {
-    changelog = "https://github.com/mjcumming/pywiim/blob/v${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/mjcumming/pywiim/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Python library for WiiM/LinkPlay device communication";
     homepage = "https://github.com/mjcumming/pywiim";
     license = lib.licenses.mit;
