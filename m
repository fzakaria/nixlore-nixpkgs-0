From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvgm: 0-unstable-2026-10-26 -> 0-unstable-2026-11-04
Date: Sat, 07 Nov 2026 18:32:55 +0000
Message-ID: <584631.patch.bc75eb870ee9@nixpkgs.nixlore.dev>
In-Reply-To: <584631@nixpkgs.nixlore.dev>
References: <584631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584631/commits/bc75eb870ee9286b013b8bbc99b8f1b89a491419
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvgm/package.nix b/pkgs/by-name/li/libvgm/package.nix
index 9fa6de74b919..b9f1ed15417a 100644
--- a/pkgs/by-name/li/libvgm/package.nix
+++ b/pkgs/by-name/li/libvgm/package.nix
@@ -38,13 +38,13 @@ assert enableTools -> enableAudio && enableEmulation && enableLibplayer;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvgm";
-  version = "0-unstable-2026-10-26";
+  version = "0-unstable-2026-11-04";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "libvgm";
-    rev = "61b62d64455e039de2a1d01498afa9e9b5f1cb88";
-    hash = "sha256-1E/kLQ58qmhXUBfHJ2mh89fl3y0pn8SI/PGe/N58bDg=";
+    rev = "c5c03a2c2514d38d2ab7b7e8dbd021af0b8292cb";
+    hash = "sha256-+8f4x1Q2EfbPmaonpEtQIad2u3mQndlJjovlIJECRGE=";
   };
 
   outputs = [
