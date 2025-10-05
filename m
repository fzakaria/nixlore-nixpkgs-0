From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x42-plugins: remove gtk2
Date: Sun, 05 Oct 2025 07:09:14 +0000
Message-ID: <448751.patch.79d136ae82fc@nixpkgs.nixlore.dev>
In-Reply-To: <448751@nixpkgs.nixlore.dev>
References: <448751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448751/commits/79d136ae82fc099a44bf158fddbd2dce12354e60
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see: Tracking issue: Remove long end-of-life GTK 2 #410814
---
 pkgs/by-name/x4/x42-plugins/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/x4/x42-plugins/package.nix b/pkgs/by-name/x4/x42-plugins/package.nix
index f235f1babda8..f66107cd786b 100644
--- a/pkgs/by-name/x4/x42-plugins/package.nix
+++ b/pkgs/by-name/x4/x42-plugins/package.nix
@@ -11,7 +11,6 @@
   libjack2,
   libGLU,
   lv2,
-  gtk2,
   cairo,
   pango,
   fftwFloat,
@@ -37,7 +36,6 @@ stdenv.mkDerivation rec {
     libsndfile
     libsamplerate
     lv2
-    gtk2
     cairo
     pango
     fftwFloat
