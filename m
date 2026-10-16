From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruffle: 0.6.0 -> 0.7.1
Date: Fri, 16 Oct 2026 16:44:51 +0000
Message-ID: <574903.patch.90c5db29900b@nixpkgs.nixlore.dev>
In-Reply-To: <574903@nixpkgs.nixlore.dev>
References: <574903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574903/commits/90c5db29900b3cbae29e654679dd4eadd1f14eca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruffle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 601dba08e239..2bf03ad84708 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -30,13 +30,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruffle";
-  version = "0.6.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "ruffle-rs";
     repo = "ruffle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mllB1T3Fws/AQsj2MRAC6QagEi5Nw9BK8QduKA/2eF8=";
+    hash = "sha256-GCpsJKpiJg+kR4y6eCkW5RaHSc1b6pf8w/S08zt//Do=";
   };
 
   postPatch =
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
                        "OpenH264Version(${major}, ${minor}, ${patch})"
     '';
 
-  cargoHash = "sha256-nSxVZXAjusE/VZvAjVeDoZasGlX19elPrgWmZuUS0B8=";
+  cargoHash = "sha256-fTfd7z98eaZabXUyi1FUWBW9HdF2geZNxfANJrkzuPE=";
   cargoBuildFlags = lib.optional withRuffleTools "--workspace";
 
   env =
