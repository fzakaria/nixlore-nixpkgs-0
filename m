From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyliebherrhomeapi: 0.5.1 -> 0.5.2
Date: Mon, 28 Sep 2026 18:41:07 +0000
Message-ID: <567977.patch.01855f42bab2@nixpkgs.nixlore.dev>
In-Reply-To: <567977@nixpkgs.nixlore.dev>
References: <567977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567977/commits/01855f42bab2c7462feb27ba3a49d0a98237d1cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyliebherrhomeapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyliebherrhomeapi/default.nix b/pkgs/development/python-modules/pyliebherrhomeapi/default.nix
index 736ea78decde..ef77c879e643 100644
--- a/pkgs/development/python-modules/pyliebherrhomeapi/default.nix
+++ b/pkgs/development/python-modules/pyliebherrhomeapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyliebherrhomeapi";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mettolen";
     repo = "pyliebherrhomeapi";
     tag = finalAttrs.version;
-    hash = "sha256-j6hdzgGMG3A2WS6nScUC65buRuhDjiNLz57Dv5hBAOs=";
+    hash = "sha256-Nejr9rSG+FNpIbTMUXcb36+LCzjLzdk8zHUFmWu2uuM=";
   };
 
   build-system = [ setuptools ];
