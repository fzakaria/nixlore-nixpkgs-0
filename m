From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aws-workspaces: add missing `ffmpeg` dependency
Date: Thu, 30 Oct 2025 07:48:05 +0000
Message-ID: <456929.patch.8ab2843df91d@nixpkgs.nixlore.dev>
In-Reply-To: <456929@nixpkgs.nixlore.dev>
References: <456929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456929/commits/8ab2843df91d3c9c44210ca7bf984e6de73defb0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See context at https://github.com/NixOS/nixpkgs/pull/411943#issuecomment-3466449268
---
 pkgs/by-name/aw/aws-workspaces/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/aw/aws-workspaces/package.nix b/pkgs/by-name/aw/aws-workspaces/package.nix
index bdcf2e63b8b8..520da33fdc94 100644
--- a/pkgs/by-name/aw/aws-workspaces/package.nix
+++ b/pkgs/by-name/aw/aws-workspaces/package.nix
@@ -3,6 +3,7 @@
   writeShellApplication,
   buildFHSEnv,
   webkitgtk_4_1,
+  ffmpeg,
   gtk3,
   pango,
   atk,
@@ -49,6 +50,7 @@ buildFHSEnv {
     custom_lsb_release
     webkitgtk_4_1
     gtk3
+    ffmpeg
     pango
     atk
     cairo
