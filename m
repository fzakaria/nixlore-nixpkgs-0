From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vbam: fix build by downgrading to ffmpeg_7
Date: Thu, 27 Nov 2025 22:45:26 +0000
Message-ID: <465761.patch.582e4070fe33@nixpkgs.nixlore.dev>
In-Reply-To: <465761@nixpkgs.nixlore.dev>
References: <465761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465761/commits/582e4070fe33e0c418ea925912eafcc00c6a606d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39e620e8c0c57a01f7ff5a80c3f27b0705afbc28)
---
 pkgs/by-name/vb/vbam/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vb/vbam/package.nix b/pkgs/by-name/vb/vbam/package.nix
index d57102d6697a..d884d63dc604 100644
--- a/pkgs/by-name/vb/vbam/package.nix
+++ b/pkgs/by-name/vb/vbam/package.nix
@@ -4,7 +4,7 @@
   cairo,
   cmake,
   fetchFromGitHub,
-  ffmpeg,
+  ffmpeg_7,
   gettext,
   wxGTK32,
   gtk3,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cairo
-    ffmpeg
+    ffmpeg_7
     gettext
     libGLU
     libGL
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
       lassulus
       netali
     ];
-    homepage = "https://vba-m.com/";
+    homepage = "https://www.visualboyadvance-m.org/";
     platforms = lib.platforms.linux;
     mainProgram = "visualboyadvance-m";
   };
