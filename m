From: "LodWKobku" <101132529+LodWKobku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] python3Packages.qq-botpy: removed unnecessery dependency
Date: Thu, 25 Jun 2026 11:24:42 +0000
Message-ID: <535249.patch.b4f3025f24fe@nixpkgs.nixlore.dev>
In-Reply-To: <535249@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249/commits/b4f3025f24fe57f5eb8694b8ac0c9a4bb848638d
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qq-botpy/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/qq-botpy/default.nix b/pkgs/development/python-modules/qq-botpy/default.nix
index 421dfae41329..698771e6a5cb 100644
--- a/pkgs/development/python-modules/qq-botpy/default.nix
+++ b/pkgs/development/python-modules/qq-botpy/default.nix
@@ -8,7 +8,6 @@
   # Dependencies
   aiohttp,
   apscheduler,
-  pre-commit,
   pyyaml,
   # Tests
   pytestCheckHook,
@@ -37,7 +36,6 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     apscheduler
-    pre-commit
     pyyaml
   ];
 
