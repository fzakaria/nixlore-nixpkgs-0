From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.photutils: 3.1.0 -> 3.1.1
Date: Fri, 23 Oct 2026 02:18:29 +0000
Message-ID: <577628.patch.0c0fa9b0153b@nixpkgs.nixlore.dev>
In-Reply-To: <577628@nixpkgs.nixlore.dev>
References: <577628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577628/commits/0c0fa9b0153ba350f6389fe9cc12e867c1ca6bdf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/photutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/photutils/default.nix b/pkgs/development/python-modules/photutils/default.nix
index 96e87b314675..c845122a3ceb 100644
--- a/pkgs/development/python-modules/photutils/default.nix
+++ b/pkgs/development/python-modules/photutils/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "photutils";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astropy";
     repo = "photutils";
     tag = finalAttrs.version;
-    hash = "sha256-yLWa5qp0vcLeHQ6/bMZQMgmlUfT3IRzlJHbyMlonaII=";
+    hash = "sha256-+du91hxC9/bI2Qkgw9G+dwxl5orBX109H01mvm2fQ/s=";
   };
 
   build-system = [
