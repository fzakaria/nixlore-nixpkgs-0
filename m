From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] space-station-14-launcher: 0.39.1 -> 0.40.1
Date: Sun, 13 Sep 2026 17:06:55 +0000
Message-ID: <562954.patch.3b6fbda5e0b6@nixpkgs.nixlore.dev>
In-Reply-To: <562954@nixpkgs.nixlore.dev>
References: <562954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562954/commits/3b6fbda5e0b62c2a2c12806247836b555ab46d8e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88160ee3bd775488b2f3767cda3242ddcbe72ffd)
---
 pkgs/by-name/sp/space-station-14-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index f4d603e7a471..b18b6e5bfa46 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -39,7 +39,7 @@
   soundfont-path ? "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2",
 }:
 let
-  version = "0.39.1";
+  version = "0.40.1";
   buildType = "Release";
 in
 buildDotnetModule {
@@ -51,7 +51,7 @@ buildDotnetModule {
     owner = "space-wizards";
     repo = "SS14.Launcher";
     tag = "v${version}";
-    hash = "sha256-u3tsPWAFMckWSHhiPqL50i9BMxR+VrLnpUSWGRRu9AA=";
+    hash = "sha256-d+pkz2N7yejZxDDh+w/EpL91zKb7ADR+wYQtO1sjKI0=";
     fetchSubmodules = true;
   };
 
