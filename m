From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-workspaces: replace `ffmpeg` with `ffmpeg-full`
Date: Wed, 19 Nov 2025 12:12:02 +0000
Message-ID: <463165.patch.0a893f38c7cb@nixpkgs.nixlore.dev>
In-Reply-To: <463165@nixpkgs.nixlore.dev>
References: <463165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463165/commits/0a893f38c7cbb3a047ca18327eb7c77ab5d85023
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-workspaces/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-workspaces/package.nix b/pkgs/by-name/aw/aws-workspaces/package.nix
index 3362e90367a0..dcffb80555a0 100644
--- a/pkgs/by-name/aw/aws-workspaces/package.nix
+++ b/pkgs/by-name/aw/aws-workspaces/package.nix
@@ -4,7 +4,7 @@
   writeShellApplication,
   buildFHSEnv,
   webkitgtk_4_1,
-  ffmpeg,
+  ffmpeg-full,
   gtk3,
   pango,
   atk,
@@ -49,7 +49,7 @@ buildFHSEnv {
     custom_lsb_release
     webkitgtk_4_1
     gtk3
-    ffmpeg
+    ffmpeg-full
     pango
     atk
     cairo
