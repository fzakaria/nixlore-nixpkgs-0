From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.obsws-python: fix version
Date: Wed, 17 Jun 2026 20:51:55 +0000
Message-ID: <532778.patch.f121b630ae8c@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/f121b630ae8ccdaf3a273349425ef8a3ee381919
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/obsws-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/obsws-python/default.nix b/pkgs/development/python-modules/obsws-python/default.nix
index f5beeab35a55..f66746bbbb14 100644
--- a/pkgs/development/python-modules/obsws-python/default.nix
+++ b/pkgs/development/python-modules/obsws-python/default.nix
@@ -8,7 +8,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "obsws-python";
-  version = "5.5";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
