From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.semaphore-bot: unbreak, add missing dep
Date: Wed, 03 Sep 2025 14:51:23 +0000
Message-ID: <439881.patch.4e61af8c5f45@nixpkgs.nixlore.dev>
In-Reply-To: <439881@nixpkgs.nixlore.dev>
References: <439881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439881/commits/4e61af8c5f456d0e129aa78da74a24bf89bb1557
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/305654842
---
 pkgs/development/python-modules/semaphore-bot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/semaphore-bot/default.nix b/pkgs/development/python-modules/semaphore-bot/default.nix
index e69a920bc8ea..a0989fda28dc 100644
--- a/pkgs/development/python-modules/semaphore-bot/default.nix
+++ b/pkgs/development/python-modules/semaphore-bot/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "anyio"
     "attrs"
-    "python-dateutil"
+    "python_dateutil"
   ];
 
   build-system = [ setuptools ];
