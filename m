From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ren-find: 0-unstable-2024-01-11 -> 0.0.4
Date: Mon, 30 Mar 2026 16:42:00 +0000
Message-ID: <505046.patch.fad8c4bfd75d@nixpkgs.nixlore.dev>
In-Reply-To: <505046@nixpkgs.nixlore.dev>
References: <505046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505046/commits/fad8c4bfd75dbc484b3078d7e077f09474bb1d69
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/ren-find/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/ren-find/package.nix b/pkgs/by-name/re/ren-find/package.nix
index ce70c4e207f7..1b44187dc4d6 100644
--- a/pkgs/by-name/re/ren-find/package.nix
+++ b/pkgs/by-name/re/ren-find/package.nix
@@ -4,18 +4,18 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ren-find";
-  version = "0-unstable-2024-01-11";
+  version = "0.0.4";
 
   src = fetchFromGitHub {
     owner = "robenkleene";
     repo = "ren-find";
-    rev = "50c40172e354caffee48932266edd7c7a76a20f";
-    hash = "sha256-zVIt6Xp+Mvym6gySvHIZJt1QgzKVP/wbTGTubWk6kzI=";
+    tag = finalAttrs.version;
+    hash = "sha256-DipYEem+Vr6lvnsSMAePjYF3yx0qWMM7CLG9ORcehJk=";
   };
 
-  cargoHash = "sha256-lSeO/GaJPZ8zosOIJRXVIEuPXaBg1GBvKBIuXtu1xZg=";
+  cargoHash = "sha256-LeYd2FFdzW35ylghEoq6Tqrg7bUXwegmWfxfQi7/tpI=";
 
   meta = {
     description = "Command-line utility that takes find-formatted lines and batch renames them";
@@ -24,4 +24,4 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [ philiptaron ];
     mainProgram = "ren";
   };
-}
+})
