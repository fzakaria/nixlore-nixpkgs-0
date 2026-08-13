From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsx2: pin ffmpeg_8
Date: Thu, 13 Aug 2026 12:24:43 +0000
Message-ID: <552272.patch.d16d9252ee72@nixpkgs.nixlore.dev>
In-Reply-To: <552272@nixpkgs.nixlore.dev>
References: <552272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552272/commits/d16d9252ee7201d066504180aaee0912592ac325
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcsx2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
index df8f52c95f5d..cfd2169eb4c2 100644
--- a/pkgs/by-name/pc/pcsx2/package.nix
+++ b/pkgs/by-name/pc/pcsx2/package.nix
@@ -6,7 +6,7 @@
   cubeb,
   curl,
   kdePackages,
-  ffmpeg,
+  ffmpeg_8,
   gtk3,
   libxrandr,
   libaio,
@@ -86,7 +86,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     kdePackages.extra-cmake-modules
     curl
-    ffmpeg
+    ffmpeg_8
     gtk3
     libaio
     libbacktrace
