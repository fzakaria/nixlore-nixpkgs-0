From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inky: 2.3.0 -> 2.4.0
Date: Wed, 22 Apr 2026 04:46:27 +0000
Message-ID: <512254.patch.0b67c4e5397c@nixpkgs.nixlore.dev>
In-Reply-To: <512254@nixpkgs.nixlore.dev>
References: <512254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512254/commits/0b67c4e5397c6e237dc1f0e6c28f6d0f33226432
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inky/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inky/default.nix b/pkgs/development/python-modules/inky/default.nix
index ee90cb351eb5..2c92ab6ea62b 100644
--- a/pkgs/development/python-modules/inky/default.nix
+++ b/pkgs/development/python-modules/inky/default.nix
@@ -15,14 +15,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "inky";
-  version = "2.3.0";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pimoroni";
     repo = "inky";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1z2AZr6mlrl1O071iWS+tbWopUEUzLZe/QTmvl2atxQ=";
+    hash = "sha256-wHAAfTAJ0MEmGrZypH/YOkyMzC+sav8fBEXnk/Q2ed0=";
   };
 
   build-system = [
