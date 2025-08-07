From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sccmhunter: 1.0.10 -> 1.1.10
Date: Thu, 07 Aug 2025 23:43:13 +0000
Message-ID: <431886.patch.2ae6edac69a7@nixpkgs.nixlore.dev>
In-Reply-To: <431886@nixpkgs.nixlore.dev>
References: <431886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431886/commits/2ae6edac69a7807da9eacfc7cf738a83764b6c58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sccmhunter/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/sccmhunter/package.nix b/pkgs/by-name/sc/sccmhunter/package.nix
index 2d4a4f773e44..8440808e1284 100644
--- a/pkgs/by-name/sc/sccmhunter/package.nix
+++ b/pkgs/by-name/sc/sccmhunter/package.nix
@@ -7,14 +7,14 @@
 }:
 python312Packages.buildPythonApplication rec {
   pname = "sccmhunter";
-  version = "1.0.10";
+  version = "1.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "garrettfoster13";
     repo = "sccmhunter";
-    rev = "v${version}";
-    hash = "sha256-h7P+ry4J26Hm1s9U37t1EDWBaYRL32WA3sk8caA1edg=";
+    tag = "v${version}";
+    hash = "sha256-657xwD5Sk8vU3MSGj7Yuu/lh7SRS25VFk/igKhq1pks=";
   };
 
   build-system = with python312Packages; [
@@ -43,7 +43,7 @@ python312Packages.buildPythonApplication rec {
   meta = {
     description = "Post exploitation tool to identify and attack SCCM related assets in an Active Directory domain";
     homepage = "https://github.com/garrettfoster13/sccmhunter";
-    changelog = "https://github.com/garrettfoster13/sccmhunter/blob/${src.rev}/changelog.md";
+    changelog = "https://github.com/garrettfoster13/sccmhunter/blob/${src.tag}/changelog.md";
     license = lib.licenses.mit;
     mainProgram = "sccmhunter.py";
     maintainers = with lib.maintainers; [ purpole ];
