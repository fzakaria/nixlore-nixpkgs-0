From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actool: 1.5.1 -> 1.6.0
Date: Tue, 14 Apr 2026 13:36:45 +0000
Message-ID: <509975.patch.1048ff2cf1a6@nixpkgs.nixlore.dev>
In-Reply-To: <509975@nixpkgs.nixlore.dev>
References: <509975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509975/commits/1048ff2cf1a634041ef9bbdc3be69f948e4cb97a
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/actool/package.nix b/pkgs/by-name/ac/actool/package.nix
index 2fea82eb7285..f611e06428b6 100644
--- a/pkgs/by-name/ac/actool/package.nix
+++ b/pkgs/by-name/ac/actool/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "actool";
-  version = "1.5.1";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "viraptor";
     repo = "actool";
     tag = finalAttrs.version;
-    hash = "sha256-HWi+MM0jMfg+nPiNFa3dG3sRuSEnS84+h3s6YRcxcAs=";
+    hash = "sha256-OJJwEZEz+nNq3W1SDXt76Vx9qvEFUUL4dyem/oc2RA4=";
   };
 
   build-system = with python3Packages; [
