From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polyphone: 2.4.1 -> 2.5.1
Date: Sun, 10 May 2026 14:37:14 +0000
Message-ID: <518715.patch.7f678e173318@nixpkgs.nixlore.dev>
In-Reply-To: <518715@nixpkgs.nixlore.dev>
References: <518715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518715/commits/7f678e17331886c8887b9705184882a2e608634a
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polyphone/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/polyphone/package.nix b/pkgs/by-name/po/polyphone/package.nix
index a352dbad23dc..a451f30b3208 100644
--- a/pkgs/by-name/po/polyphone/package.nix
+++ b/pkgs/by-name/po/polyphone/package.nix
@@ -8,19 +8,20 @@
   libjack2,
   libogg,
   libvorbis,
+  libsndfile,
   rtmidi,
   kdePackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.4.1";
+  version = "2.5.1";
   pname = "polyphone";
 
   src = fetchFromGitHub {
     owner = "davy7125";
     repo = "polyphone";
     tag = finalAttrs.version;
-    hash = "sha256-43EswCgNJv11Ov+4vmj2vS/yJ2atyzkRmk/SoCKYD/0=";
+    hash = "sha256-zs8fdHC1/bR2m05+SEmsMPyxATE/KHcAj57DNYt63rQ=";
   };
 
   nativeBuildInputs = [
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjack2
     libogg
     libvorbis
+    libsndfile
     kdePackages.qtsvg
     kdePackages.qtwayland
     rtmidi
