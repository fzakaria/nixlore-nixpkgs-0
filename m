From: "alden" <84120+alden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fooyin: 0.11.1 -> 0.12.1
Date: Thu, 06 Aug 2026 16:03:10 +0000
Message-ID: <549919.patch.77a62809ec98@nixpkgs.nixlore.dev>
In-Reply-To: <549919@nixpkgs.nixlore.dev>
References: <549919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549919/commits/77a62809ec98d521e773f59d6e2e91369be9426e
X-GitHub-Login: alden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fooyin/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index 32fae334adf9..d4315af0647b 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -16,6 +16,7 @@
   libopenmpt,
   soundtouch,
   soxr,
+  libpulseaudio,
   game-music-emu,
   SDL2,
   icu,
@@ -26,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.11.1";
+  version = "0.12.1";
 
   __structuredAttrs = true;
 
@@ -34,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fooyin";
     repo = "fooyin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-228hxjKkxE0ILzP8dnIS21R3AW9Y0+wutgcYlQdCgXc=";
+    hash = "sha256-TdmMnfR4duRDIApOQ5U3H3KwTVnlPKZG0sM3obpSU2w=";
   };
 
   buildInputs = [
@@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     game-music-emu
     soundtouch
     soxr
+    libpulseaudio
   ];
 
   nativeBuildInputs = [
