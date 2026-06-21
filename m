From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coturn: 4.9.0 -> 4.13.1
Date: Sun, 21 Jun 2026 09:49:49 +0000
Message-ID: <533867.patch.cb2f88d2287d@nixpkgs.nixlore.dev>
In-Reply-To: <533867@nixpkgs.nixlore.dev>
References: <533867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533867/commits/cb2f88d2287df8561f8c41ac4cf8bdde0b2afdef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coturn/coturn/compare/4.9.0...4.13.1

Changelog: https://github.com/coturn/coturn/blob/4.13.1/ChangeLog
(cherry picked from commit e4c209e20d2852971de6537ebcecb075d79bd185)
---
 pkgs/by-name/co/coturn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coturn/package.nix b/pkgs/by-name/co/coturn/package.nix
index 70befe6306cb..142647a7f086 100644
--- a/pkgs/by-name/co/coturn/package.nix
+++ b/pkgs/by-name/co/coturn/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "coturn";
-  version = "4.9.0";
+  version = "4.13.1";
 
   src = fetchFromGitHub {
     owner = "coturn";
     repo = "coturn";
     tag = finalAttrs.version;
-    hash = "sha256-NSdmz5ZkzgP+kP6iutYX8+l1b4ErgB+kicskTn6OlRE=";
+    hash = "sha256-66bPrw/jUleEOKBBdNDa8qyxxQCiLk5saTnUQfDdTak=";
   };
 
   nativeBuildInputs = [
