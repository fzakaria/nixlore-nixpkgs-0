From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunwind: add powerpc-linux to meta.platforms
Date: Wed, 10 Sep 2025 16:29:27 +0000
Message-ID: <441816.patch.8db7fb521ad7@nixpkgs.nixlore.dev>
In-Reply-To: <441816@nixpkgs.nixlore.dev>
References: <441816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441816/commits/8db7fb521ad70306604c70f2a22891daf408bd30
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libunwind/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libunwind/default.nix b/pkgs/development/libraries/libunwind/default.nix
index fdd972ef46d7..29b2c9664794 100644
--- a/pkgs/development/libraries/libunwind/default.nix
+++ b/pkgs/development/libraries/libunwind/default.nix
@@ -87,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
       "loongarch64-linux"
       "mips64el-linux"
       "mipsel-linux"
+      "powerpc-linux"
       "powerpc64-linux"
       "powerpc64le-linux"
       "riscv64-linux"
