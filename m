From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.mpv-webm: 0-unstable-2026-09-12 -> 0-unstable-2026-09-14
Date: Wed, 23 Sep 2026 10:55:12 +0000
Message-ID: <566145.patch.bbf9507ae59e@nixpkgs.nixlore.dev>
In-Reply-To: <566145@nixpkgs.nixlore.dev>
References: <566145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566145/commits/bbf9507ae59ef1f4a281b77b7814e41e08725bf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/mpv-webm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix b/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
index 08d83d8f32a0..adb8dc5593a7 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
@@ -8,13 +8,13 @@
 
 buildLua {
   pname = "mpv-webm";
-  version = "0-unstable-2026-09-12";
+  version = "0-unstable-2026-09-14";
 
   src = fetchFromGitHub {
     owner = "ekisu";
     repo = "mpv-webm";
-    rev = "7d0a5c45ed6b878ddb1a5b609bb92388b27849f8";
-    hash = "sha256-m9IoyRiYzbePGxf4WfcXM8uHljAnnBOS3VK4P4GFR98=";
+    rev = "395a5835909df26b556b4e929498d93f95638270";
+    hash = "sha256-hWX7RySnvzVBz3d/MnJuex4ZJ7Z/RnyNIAr2YaecmqY=";
   };
   passthru.updateScript = unstableGitUpdater {
     # only "latest" tag pointing at HEAD
