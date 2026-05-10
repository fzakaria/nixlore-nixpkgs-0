From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruffle: 0.2.0-nightly-2026-04-23 -> 0.2.0-nightly-2026-05-18
Date: Sun, 10 May 2026 15:54:33 +0000
Message-ID: <518733.patch.cc190f381f45@nixpkgs.nixlore.dev>
In-Reply-To: <518733@nixpkgs.nixlore.dev>
References: <518733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518733/commits/cc190f381f45f5d1c22ebba9e9fa227e167450e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruffle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 35d9bcf850af..f5939c91c387 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -27,13 +27,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruffle";
-  version = "0.2.0-nightly-2026-04-23";
+  version = "0.2.0-nightly-2026-05-18";
 
   src = fetchFromGitHub {
     owner = "ruffle-rs";
     repo = "ruffle";
     tag = lib.strings.removePrefix "0.2.0-" finalAttrs.version;
-    hash = "sha256-v8o5HbwL/nMcrKcJSFfO9EHeaIeCakHgmSpQSwEOO3I=";
+    hash = "sha256-KSFH4LkMPyOSX7XE42++DU/QAZPINuUCku5fJxgiNW4=";
   };
 
   postPatch =
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
                        "OpenH264Version(${major}, ${minor}, ${patch})"
     '';
 
-  cargoHash = "sha256-wQ2rM0O9X7xLZsIwdMrIApdDd5nSaDFj+e1TZkSPptU=";
+  cargoHash = "sha256-YKJP7jqLuurqgIR6sngx/gR0B+aPOE/sbKz+kQzEV/0=";
   cargoBuildFlags = lib.optional withRuffleTools "--workspace";
 
   env =
