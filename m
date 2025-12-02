From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-workspaces: use `ffmpeg_7`
Date: Tue, 02 Dec 2025 21:42:13 +0000
Message-ID: <467276.patch.6bbc373e031b@nixpkgs.nixlore.dev>
In-Reply-To: <467276@nixpkgs.nixlore.dev>
References: <467276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467276/commits/6bbc373e031bec4151f569093f9de16274192d8c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: https://github.com/NixOS/nixpkgs/pull/463165#issuecomment-3580900358
(cherry picked from commit 092baa336526253dbd4c86f6aebae6fa7ddc51d5)
---
 pkgs/by-name/aw/aws-workspaces/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-workspaces/package.nix b/pkgs/by-name/aw/aws-workspaces/package.nix
index dcffb80555a0..14c74efa0f12 100644
--- a/pkgs/by-name/aw/aws-workspaces/package.nix
+++ b/pkgs/by-name/aw/aws-workspaces/package.nix
@@ -4,7 +4,7 @@
   writeShellApplication,
   buildFHSEnv,
   webkitgtk_4_1,
-  ffmpeg-full,
+  ffmpeg_7,
   gtk3,
   pango,
   atk,
@@ -49,7 +49,7 @@ buildFHSEnv {
     custom_lsb_release
     webkitgtk_4_1
     gtk3
-    ffmpeg-full
+    ffmpeg_7
     pango
     atk
     cairo
