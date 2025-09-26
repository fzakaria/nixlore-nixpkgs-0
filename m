From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] love: add missing libGLU dependency for Linux builds
Date: Fri, 26 Sep 2025 09:32:54 +0000
Message-ID: <446288.patch.19455a8632a0@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/19455a8632a02dfa42d2c86d996897178a41ce27
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/love/11.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
index 4e652ccea64e..71ea9517ebaf 100644
--- a/pkgs/development/interpreters/love/11.nix
+++ b/pkgs/development/interpreters/love/11.nix
@@ -19,6 +19,7 @@
   mpg123,
   lua5_1,
   libGL,
+  libGLU,
   libX11,
   libXext,
   libXrandr,
@@ -61,6 +62,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.isLinux [
     libGL
+    libGLU
     libX11
     libXext
     libXrandr
