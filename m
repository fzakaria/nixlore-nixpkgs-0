From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.marko: 2.2.4 -> 2.2.5
Date: Wed, 28 Oct 2026 14:31:34 +0000
Message-ID: <580074.patch.24d4fac7d784@nixpkgs.nixlore.dev>
In-Reply-To: <580074@nixpkgs.nixlore.dev>
References: <580074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580074/commits/24d4fac7d784b75ab999ee742bb700315652f271
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marko/default.nix b/pkgs/development/python-modules/marko/default.nix
index 37c74b15e049..93d84f5e3e75 100644
--- a/pkgs/development/python-modules/marko/default.nix
+++ b/pkgs/development/python-modules/marko/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "marko";
-  version = "2.2.4";
+  version = "2.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frostming";
     repo = "marko";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Md/cHuCDUW5rbOm6AE4jwRRr+hUqJkQRMn4hwq0c2ZY=";
+    hash = "sha256-YFFv49JILk1VB8KhK3d0IK1A9fShFyy1Qvk7hGO45PM=";
   };
 
   build-system = [ pdm-backend ];
