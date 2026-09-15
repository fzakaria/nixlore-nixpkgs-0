From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] somo: 1.3.4 -> 1.4.0
Date: Tue, 15 Sep 2026 12:55:31 +0000
Message-ID: <563578.patch.6a5a3921bfc5@nixpkgs.nixlore.dev>
In-Reply-To: <563578@nixpkgs.nixlore.dev>
References: <563578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563578/commits/6a5a3921bfc5ce3998921bb5c35f74a83605846c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/somo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/somo/package.nix b/pkgs/by-name/so/somo/package.nix
index bf5da00b6476..534eb1a5a260 100644
--- a/pkgs/by-name/so/somo/package.nix
+++ b/pkgs/by-name/so/somo/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "somo";
-  version = "1.3.4";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "theopfr";
     repo = "somo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MSTXub5S3LQqflJ2j1Wxzw7lXZE9kwWrURAPROFa95s=";
+    hash = "sha256-uIuJ28b5Lh+SOcLj++572Bbe9T/qgAhT9D83H5ToLIk=";
   };
 
-  cargoHash = "sha256-wm80KbxvsffPA9KqOfVJpokMZsMgm3w4LQjf+XLzSp4=";
+  cargoHash = "sha256-dJnWePo91N6Ij1f6NL4dIm2dVTpo9jSaxLapMYIE1Qw=";
 
   nativeBuildInputs = [
     installShellFiles
