From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] qm-dsp: fix homepage
Date: Fri, 25 Sep 2026 22:33:56 +0000
Message-ID: <566990.patch.7cbad2fc2be6@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/7cbad2fc2be6e19f95582214e11006a43291f1b5
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qm-dsp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qm/qm-dsp/package.nix b/pkgs/by-name/qm/qm-dsp/package.nix
index d1a40ccf04e5..c0ef2009fd91 100644
--- a/pkgs/by-name/qm/qm-dsp/package.nix
+++ b/pkgs/by-name/qm/qm-dsp/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "C++ library of functions for DSP and Music Informatics purposes";
-    homepage = "https://code.soundsoftware.ac.uk/projects/qm-dsp";
+    homepage = "https://github.com/c4dm/qm-dsp";
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
     platforms = lib.platforms.unix;
