From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gogdl: 1.2.0 -> 1.2.1
Date: Fri, 20 Feb 2026 23:31:52 +0000
Message-ID: <492615.patch.0be652727737@nixpkgs.nixlore.dev>
In-Reply-To: <492615@nixpkgs.nixlore.dev>
References: <492615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492615/commits/0be652727737e7807c838ff21c2169b86a51df30
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/Heroic-Games-Launcher/heroic-gogdl/releases/tag/v1.2.1
Diff:
https://github.com/Heroic-Games-Launcher/heroic-gogdl/compare/v1.2.0...v1.2.1
---
 pkgs/by-name/go/gogdl/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gogdl/package.nix b/pkgs/by-name/go/gogdl/package.nix
index f27bef651e35..8d10143de43d 100644
--- a/pkgs/by-name/go/gogdl/package.nix
+++ b/pkgs/by-name/go/gogdl/package.nix
@@ -6,16 +6,15 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gogdl";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Heroic-Games-Launcher";
     repo = "heroic-gogdl";
-    # two commits after the v1.2.0 tag, because the release messed up submodule fetching
-    rev = "9759dfb1f50e0c68854f938e9568d84cab59652c";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-yjiPHEiZjs9TnBRaKzm1TpLcPK0tfIrzM30DX66m+1Y=";
+    hash = "sha256-qYarDcwrVrTpLHQYdWQvXL5+V1wMyL06+n5t6LXKBHI=";
   };
 
   build-system = with python3Packages; [
