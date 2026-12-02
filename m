From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codediff-watcher: 0.28.1 -> 0.37.0
Date: Wed, 02 Dec 2026 10:15:02 +0000
Message-ID: <596535.patch.27219dd01c93@nixpkgs.nixlore.dev>
In-Reply-To: <596535@nixpkgs.nixlore.dev>
References: <596535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596535/commits/27219dd01c93dad120dff62d9ef6a07afc788658
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1be335836b49f410eb197e0d5154fa38bb06c1f5)
---
 pkgs/by-name/co/codediff-watcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codediff-watcher/package.nix b/pkgs/by-name/co/codediff-watcher/package.nix
index 6bb2342d5298..9f8f3a4587de 100644
--- a/pkgs/by-name/co/codediff-watcher/package.nix
+++ b/pkgs/by-name/co/codediff-watcher/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codediff-watcher";
-  version = "0.28.1";
+  version = "0.37.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "esmuellert";
     repo = "codediff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kI/dGVlKc0XcAViCP8kzuqE90YEaKZ1eJsncV0esEtw=";
+    hash = "sha256-DDHcy9Qe6cl0sFNpvincrecWE/l7gsyHzkIDzizNWxA=";
   };
 
-  cargoHash = "sha256-gQKJPoZdV9XtFHbove8NXZEGdwaJQDVeZfrgtYd2iIA=";
+  cargoHash = "sha256-DTm0O28+qxQvEIa3MMyo+ieFwotV/A2GoJGemFlXYuw=";
 
   buildAndTestSubdir = "crates/watcher";
 
