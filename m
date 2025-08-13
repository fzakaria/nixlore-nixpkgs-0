From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] mesa-demos: depend on libxcb independently of libx11 propagating it
Date: Wed, 13 Aug 2025 15:08:06 +0000
Message-ID: <433420.patch.bf894cb8d8da@nixpkgs.nixlore.dev>
In-Reply-To: <433420@nixpkgs.nixlore.dev>
References: <433420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433420/commits/bf894cb8d8da8162dc38d645c312b6b4d0c6f829
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mesa-demos/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/mesa-demos/package.nix b/pkgs/by-name/me/mesa-demos/package.nix
index 362d98b0bffa..c4aa6350630b 100644
--- a/pkgs/by-name/me/mesa-demos/package.nix
+++ b/pkgs/by-name/me/mesa-demos/package.nix
@@ -6,6 +6,7 @@
   libGL,
   libGLU,
   libX11,
+  libxcb,
   libXext,
   libgbm,
   mesa,
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libglut
     libX11
+    libxcb
     libXext
     libGL
     libGLU
