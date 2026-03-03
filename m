From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.54.0 -> 0.54.1
Date: Tue, 03 Mar 2026 22:26:38 +0000
Message-ID: <496364.patch.d5160e42d05a@nixpkgs.nixlore.dev>
In-Reply-To: <496364@nixpkgs.nixlore.dev>
References: <496364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496364/commits/d5160e42d05aefe70c0133f7839a987ed305f52c
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  6 ++----
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index a1f2a9a28589..76ddb792dc70 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "main",
-  "commit_hash": "0002f148c9a4fe421a9d33c0faa5528cdc411e62",
-  "commit_message": "version: bump to 0.54.0",
-  "date": "2026-02-27",
-  "tag": "v0.54.0"
+  "branch": "v0.54.1-b",
+  "commit_hash": "4b07770b9ef1cceb2e6f56d33538aaffb9186b9c",
+  "commit_message": "[gha] Nix: update inputs",
+  "date": "2026-03-03",
+  "tag": "v0.54.1"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 61dd6c073fbc..6e0e5fcf3644 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -6,8 +6,6 @@
   pkg-config,
   makeWrapper,
   cmake,
-  meson,
-  ninja,
   aquamarine,
   binutils,
   cairo,
@@ -82,14 +80,14 @@ let
 in
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.54.0";
+  version = "0.54.1";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wfiduannx1mWvsGAfuMk8ipOU3AAFuJYPNV4D++dhPY=";
+    hash = "sha256-dBp+WAfAGkqavjM77Ki7/wi/Bn23Bg7uHPI06OeHk4c=";
   };
 
   postPatch = ''
