From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruffle: 0.5.0 -> 0.6.0
Date: Sat, 12 Sep 2026 00:19:00 +0000
Message-ID: <562427.patch.1bb8d2aef0d4@nixpkgs.nixlore.dev>
In-Reply-To: <562427@nixpkgs.nixlore.dev>
References: <562427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562427/commits/1bb8d2aef0d41113929566a7f79d9b5ad87cad63
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruffle/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 22d1aa04bd4f..601dba08e239 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -30,13 +30,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruffle";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "ruffle-rs";
     repo = "ruffle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/x9blMac62JqA5eWUBqye3g2PWVWYJlOaPysXNSahgA=";
+    hash = "sha256-mllB1T3Fws/AQsj2MRAC6QagEi5Nw9BK8QduKA/2eF8=";
   };
 
   postPatch =
@@ -52,12 +52,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
                        "OpenH264Version(${major}, ${minor}, ${patch})"
     '';
 
-  cargoHash = "sha256-DSSKisWHbI0Cwiuqyg6EzvHIXB6fdV17nhXDQnqQIdM=";
+  cargoHash = "sha256-nSxVZXAjusE/VZvAjVeDoZasGlX19elPrgWmZuUS0B8=";
   cargoBuildFlags = lib.optional withRuffleTools "--workspace";
 
   env =
     let
-      commitDate = "2026-07-19";
+      commitDate = "2026-09-06";
     in
     {
       VERGEN_IDEMPOTENT = "1";
