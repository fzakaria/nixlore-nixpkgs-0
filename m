From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] space-station-14-launcher: 0.36.1 -> 0.37.1
Date: Sat, 03 Jan 2026 13:34:51 +0000
Message-ID: <476596.patch.40bc78d0e3f0@nixpkgs.nixlore.dev>
In-Reply-To: <476596@nixpkgs.nixlore.dev>
References: <476596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476596/commits/40bc78d0e3f0e4e635dd0ad8e8963d0ba7c6719a
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c3985d6229e33d0198c7a7316d9cffc241f958a3)

Reason: version cannot be used for playing SS14 due to being too outdated
---
 pkgs/by-name/sp/space-station-14-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index a232786f3f8d..33805436c895 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -37,7 +37,7 @@
   soundfont-path ? "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2",
 }:
 let
-  version = "0.36.1";
+  version = "0.37.1";
   pname = "space-station-14-launcher";
 in
 buildDotnetModule rec {
@@ -51,7 +51,7 @@ buildDotnetModule rec {
     owner = "space-wizards";
     repo = "SS14.Launcher";
     tag = "v${version}";
-    hash = "sha256-6wH2CkTuwy+a3EGpKrdLDsIaQ7oZc2I1OLdmAREMazw=";
+    hash = "sha256-83eBAT+NuwwpC30Xc5bJEs++tTYlY3akMaizQgNHOsA=";
     fetchSubmodules = true;
   };
 
