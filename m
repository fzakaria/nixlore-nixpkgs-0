From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shadowsocks-libev: update repo name
Date: Mon, 12 Oct 2026 00:03:04 +0000
Message-ID: <573017.patch.ab5b7a485915@nixpkgs.nixlore.dev>
In-Reply-To: <573017@nixpkgs.nixlore.dev>
References: <573017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573017/commits/ab5b7a485915d08cc52856e9eb14fc810af443a3
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadowsocks-libev/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shadowsocks-libev/package.nix b/pkgs/by-name/sh/shadowsocks-libev/package.nix
index aed2c88bc4d1..e5a268770b56 100644
--- a/pkgs/by-name/sh/shadowsocks-libev/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-libev/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Git tag includes CMake build files which are much more convenient.
   src = fetchFromGitHub {
     owner = "shadowsocks";
-    repo = "shadowsocks-libev";
+    repo = "shadowsocks-c";
     tag = "v${finalAttrs.version}";
     hash = "sha256-XrS/qi4oAchdisvicrGmpe3jeDgYDACsvVU6iXQyQCM=";
     fetchSubmodules = true;
