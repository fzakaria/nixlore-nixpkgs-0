From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.pillow: 12.1.1 -> 12.2.0
Date: Mon, 25 May 2026 13:21:16 +0000
Message-ID: <524014.patch.eb9edd8e6e25@nixpkgs.nixlore.dev>
In-Reply-To: <524014@nixpkgs.nixlore.dev>
References: <524014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524014/commits/eb9edd8e6e25c588b98fc3eb9be11b19af60a823
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pillow.readthedocs.io/en/stable/releasenotes/12.2.0.html
(cherry picked from commit 7a19eeb8ee773a6375fc14d276ecf5912f742f66)
---
 pkgs/development/python-modules/pillow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 94debf52dc9d..057391033b0f 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -45,14 +45,14 @@
 
 buildPythonPackage rec {
   pname = "pillow";
-  version = "12.1.1";
+  version = "12.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-pillow";
     repo = "pillow";
     tag = version;
-    hash = "sha256-NlmNabyoHiakwvomjivTA7N304ovNCMDSaBLSmcmZ7w=";
+    hash = "sha256-7w6FbZLTAoUMvLtSPvafk3wSRv8TrkAAfgZ/dfu3HpA=";
   };
 
   patches = [
