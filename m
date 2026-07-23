From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rio-tiler: 9.4.0 -> 9.4.2
Date: Thu, 23 Jul 2026 11:28:07 +0000
Message-ID: <544839.patch.6d5c548236fc@nixpkgs.nixlore.dev>
In-Reply-To: <544839@nixpkgs.nixlore.dev>
References: <544839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544839/commits/6d5c548236fccc5a597a8edcfa51acac7269e4d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rio-tiler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rio-tiler/default.nix b/pkgs/development/python-modules/rio-tiler/default.nix
index bc62ed5afb3c..17533f362dda 100644
--- a/pkgs/development/python-modules/rio-tiler/default.nix
+++ b/pkgs/development/python-modules/rio-tiler/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rio-tiler";
-  version = "9.4.0";
+  version = "9.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cogeotiff";
     repo = "rio-tiler";
     tag = finalAttrs.version;
-    hash = "sha256-A3GBH9IALmjL1TvJ4fzZyIqd+y4F2ggItpzR+cXH5X0=";
+    hash = "sha256-Jt+agF/t6uLEiOBN/FVZfxrYsY2O8tieiRVzXYpOLVw=";
   };
 
   build-system = [ hatchling ];
