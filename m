From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: convert deprecated license `apsl10` to `apple-psl10`
Date: Sat, 05 Sep 2026 00:37:26 +0000
Message-ID: <560060.patch.3d6f41dd1dd4@nixpkgs.nixlore.dev>
In-Reply-To: <560060@nixpkgs.nixlore.dev>
References: <560060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560060/commits/3d6f41dd1dd41941acfd99dd004a06b02b8f2cee
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix | 2 +-
 pkgs/os-specific/darwin/by-name/lo/locale/package.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
index 6ea659f142aa..73e36f37a820 100644
--- a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
@@ -98,7 +98,7 @@ mkAppleDerivation {
   meta = {
     description = "Advanced commands package for Darwin";
     license = [
-      lib.licenses.apsl10
+      lib.licenses.apple-psl10
       lib.licenses.apsl20
     ];
   };
diff --git a/pkgs/os-specific/darwin/by-name/lo/locale/package.nix b/pkgs/os-specific/darwin/by-name/lo/locale/package.nix
index 78be8eec1f29..9d39df3382ea 100644
--- a/pkgs/os-specific/darwin/by-name/lo/locale/package.nix
+++ b/pkgs/os-specific/darwin/by-name/lo/locale/package.nix
@@ -56,7 +56,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Locale data for Darwin";
     homepage = "https://github.com/apple-oss-distributions/adv_cmds";
     license = [
-      lib.licenses.apsl10
+      lib.licenses.apple-psl10
       lib.licenses.apsl20
     ];
     teams = [ lib.teams.darwin ];
