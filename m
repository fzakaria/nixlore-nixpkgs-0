From: "Michaili K" <git@michaili.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libtas: add libxcb to build inputs
Date: Mon, 16 Mar 2026 13:16:32 +0000
Message-ID: <500402.patch.600f4f8e4313@nixpkgs.nixlore.dev>
In-Reply-To: <500402@nixpkgs.nixlore.dev>
References: <500402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500402/commits/600f4f8e4313ef2594389986ed821e4dddebce82
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/clementgallet/libTAS/commit/d56e7a95cb47221a17b8ddc9c1c1b0e7f52c32e3
libTAS now depends on libxcb-xinput.
---
 pkgs/by-name/li/libtas/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
index 15959a6b907b..a8f0d8329de9 100644
--- a/pkgs/by-name/li/libtas/package.nix
+++ b/pkgs/by-name/li/libtas/package.nix
@@ -10,6 +10,7 @@
   ffmpeg,
   lua5_4,
   qt5,
+  libxcb,
   libxi,
   file,
   binutils,
@@ -49,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg
     lua5_4
     qt5.qtbase
+    libxcb
   ];
 
   configureFlags = [
