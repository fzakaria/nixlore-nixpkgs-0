From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapillary_tools: 0.14.7 -> 0.15.0
Date: Sat, 07 Nov 2026 14:48:40 +0000
Message-ID: <584523.patch.c493d4a935d1@nixpkgs.nixlore.dev>
In-Reply-To: <584523@nixpkgs.nixlore.dev>
References: <584523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584523/commits/c493d4a935d145c647f354f8dc4761fcc00fa0fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapillary_tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mapillary_tools/package.nix b/pkgs/by-name/ma/mapillary_tools/package.nix
index d738b76c7a5f..f25d05173098 100644
--- a/pkgs/by-name/ma/mapillary_tools/package.nix
+++ b/pkgs/by-name/ma/mapillary_tools/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mapillary-tools";
-  version = "0.14.7";
+  version = "0.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mapillary";
     repo = "mapillary_tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V9Ear1yYy+yf0pdICDylBAA+hCz9aWDuPuIqRV4qEUQ=";
+    hash = "sha256-hrHenORxGgjOCuEl6IIRhWvAXXeHPkRNoFKdsmlxlIc=";
   };
 
   build-system = with python3Packages; [
