From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ss14-launcher: 0.40.3 -> 0.40.4
Date: Wed, 04 Nov 2026 10:43:34 +0000
Message-ID: <583139.patch.6a4d12b8bb74@nixpkgs.nixlore.dev>
In-Reply-To: <583139@nixpkgs.nixlore.dev>
References: <583139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583139/commits/6a4d12b8bb74fdbc385f7631820e57997f5b7a5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ss14-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/ss14-launcher/package.nix b/pkgs/by-name/ss/ss14-launcher/package.nix
index b7cc17b37c04..4080a199ceec 100644
--- a/pkgs/by-name/ss/ss14-launcher/package.nix
+++ b/pkgs/by-name/ss/ss14-launcher/package.nix
@@ -37,7 +37,7 @@
   soundfont-path ? "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2",
 }:
 let
-  version = "0.40.3";
+  version = "0.40.4";
   buildType = "Release";
 in
 buildDotnetModule {
@@ -49,7 +49,7 @@ buildDotnetModule {
     owner = "space-wizards";
     repo = "SS14.Launcher";
     tag = "v${version}";
-    hash = "sha256-VFwL4OlEvtWDHvNP8meOlCWheK+J6jKyAwZlryMNRqg=";
+    hash = "sha256-yXgIc3jCeFJ4OdCifIccCO0v20r+EYsDhZZhqC/Vlmc=";
     fetchSubmodules = true;
   };
 
