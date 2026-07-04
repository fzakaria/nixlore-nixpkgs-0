From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_07/13]_[Backport_release-26.05]_tmuxp:_1.70.0_=E2=86=92_?= =?utf-8?q?1.71.0?=
Date: Sat, 04 Jul 2026 22:21:20 +0000
Message-ID: <538510.patch.5b373f5acddb@nixpkgs.nixlore.dev>
In-Reply-To: <538510@nixpkgs.nixlore.dev>
References: <538510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538510/commits/5b373f5acddba70923e6db149772b3e3f2e7b54e
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cffe9b926b81b1652fce36122104da631fd5a0a4)
---
 pkgs/by-name/tm/tmuxp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tm/tmuxp/package.nix b/pkgs/by-name/tm/tmuxp/package.nix
index 1eca86be3018..af15e89c0bdc 100644
--- a/pkgs/by-name/tm/tmuxp/package.nix
+++ b/pkgs/by-name/tm/tmuxp/package.nix
@@ -7,12 +7,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tmuxp";
-  version = "1.70.0";
+  version = "1.71.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-XanIOOlZjN5K4hTyd/n0mFotB7GAreQhp6UimdQp+Vw=";
+    hash = "sha256-+Nsr4gNem/gB6ZMre53rfuM8Kwkiu86aGJmrxiFRorY=";
   };
 
   build-system = with python3Packages; [
