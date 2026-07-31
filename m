From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.green: add changelog
Date: Fri, 31 Jul 2026 13:22:54 +0000
Message-ID: <547757.patch.758669cc3722@nixpkgs.nixlore.dev>
In-Reply-To: <547757@nixpkgs.nixlore.dev>
References: <547757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547757/commits/758669cc372258ae578d3a3d2d897beccaa44673
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/green/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/green/default.nix b/pkgs/development/python-modules/green/default.nix
index 4b2fc93de224..9e5d11b502b5 100644
--- a/pkgs/development/python-modules/green/default.nix
+++ b/pkgs/development/python-modules/green/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python test runner";
     homepage = "https://github.com/CleanCut/green";
+    changelog = "https://github.com/CleanCut/green/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
