From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: convert deprecated license `apsl20` to `apple-psl20`
Date: Sat, 05 Sep 2026 00:37:27 +0000
Message-ID: <560060.patch.bfa61f6a000b@nixpkgs.nixlore.dev>
In-Reply-To: <560060@nixpkgs.nixlore.dev>
References: <560060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560060/commits/bfa61f6a000b7a3e7a820ab863dc9644d90b902c
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix | 2 +-
 pkgs/os-specific/darwin/by-name/lo/locale/package.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
index 73e36f37a820..3c086e1f2549 100644
--- a/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ad/adv_cmds/package.nix
@@ -99,7 +99,7 @@ mkAppleDerivation {
     description = "Advanced commands package for Darwin";
     license = [
       lib.licenses.apple-psl10
-      lib.licenses.apsl20
+      lib.licenses.apple-psl20
     ];
   };
 }
diff --git a/pkgs/os-specific/darwin/by-name/lo/locale/package.nix b/pkgs/os-specific/darwin/by-name/lo/locale/package.nix
index 9d39df3382ea..8defe895a86e 100644
--- a/pkgs/os-specific/darwin/by-name/lo/locale/package.nix
+++ b/pkgs/os-specific/darwin/by-name/lo/locale/package.nix
@@ -57,7 +57,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/apple-oss-distributions/adv_cmds";
     license = [
       lib.licenses.apple-psl10
-      lib.licenses.apsl20
+      lib.licenses.apple-psl20
     ];
     teams = [ lib.teams.darwin ];
   };
