From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] SDL_audiolib: add libogg
Date: Thu, 13 Aug 2026 18:42:50 +0000
Message-ID: <552375.patch.84b4764d0b2e@nixpkgs.nixlore.dev>
In-Reply-To: <552375@nixpkgs.nixlore.dev>
References: <552375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552375/commits/84b4764d0b2e86d388fc9c85b7eab3e138aaa429
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_audiolib/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
index 173b7156d323..3d570de6fd3c 100644
--- a/pkgs/by-name/sd/SDL_audiolib/package.nix
+++ b/pkgs/by-name/sd/SDL_audiolib/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   stdenv,
+  libogg,
   flac,
   fmt_11,
 }:
@@ -29,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
+    libogg # required by flac
     flac
     fmt_11
   ];
