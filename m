From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.osmc-skin: 20.1.0 -> 21.1.1; unbreak
Date: Mon, 13 Oct 2025 01:41:41 +0000
Message-ID: <451522.patch.a83bfa3f723d@nixpkgs.nixlore.dev>
In-Reply-To: <451522@nixpkgs.nixlore.dev>
References: <451522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451522/commits/a83bfa3f723d5e31e2dc64c27b8adf65faffc8e5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/osmc/skin.osmc/compare/v20.1.0-August-update...v21.1.1-August-update

Changelog: https://github.com/osmc/skin.osmc/blob/v21.1.1-August-update/Changelog.md
---
 pkgs/applications/video/kodi/addons/osmc-skin/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/osmc-skin/default.nix b/pkgs/applications/video/kodi/addons/osmc-skin/default.nix
index 0fddffde51f8..b45b7d51255c 100644
--- a/pkgs/applications/video/kodi/addons/osmc-skin/default.nix
+++ b/pkgs/applications/video/kodi/addons/osmc-skin/default.nix
@@ -6,13 +6,13 @@
 buildKodiAddon rec {
   pname = "osmc-skin";
   namespace = "skin.osmc";
-  version = "20.1.0";
+  version = "21.1.1";
 
   src = fetchFromGitHub {
     owner = "osmc";
     repo = namespace;
-    rev = "v20.1.0-August-update";
-    sha256 = "E/+gC7NlVRMaymeYMBO39/+rs0blDjr2zIROr24ekzQ=";
+    tag = "v${version}-August-update";
+    hash = "sha256-3BR6HfKefuyybDv9c/ZkkZMRDyWNZWpftulXyUAD9nY=";
   };
 
   meta = with lib; {
@@ -21,7 +21,5 @@ buildKodiAddon rec {
     platforms = platforms.all;
     maintainers = [ ];
     license = licenses.cc-by-nc-sa-30;
-
-    broken = true; # no release for kodi 21
   };
 }
