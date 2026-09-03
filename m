From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.anndata: 0.13.2 -> 0.13.3.post0
Date: Thu, 03 Sep 2026 22:38:10 +0000
Message-ID: <559682.patch.6f5fa335e137@nixpkgs.nixlore.dev>
In-Reply-To: <559682@nixpkgs.nixlore.dev>
References: <559682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559682/commits/6f5fa335e13713afc8bd574b2372cfb7a9fa6a3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anndata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
index 6bd4467dac3a..4117ac0ec2c7 100644
--- a/pkgs/development/python-modules/anndata/default.nix
+++ b/pkgs/development/python-modules/anndata/default.nix
@@ -40,7 +40,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "anndata";
-  version = "0.13.2";
+  version = "0.13.3.post0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scverse";
     repo = "anndata";
     tag = finalAttrs.version;
-    hash = "sha256-Iw8LJklySaJGcyvtv6nl81xC63+bALtmH83H+LidHkQ=";
+    hash = "sha256-ApwWoSVfeYqIP10HbIBl/3WJTcQjiZEVKgPSiEVOiv4=";
   };
 
   build-system = [
