From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] libuv: add fixme(time32)
Date: Thu, 08 Oct 2026 18:10:10 +0000
Message-ID: <571813.patch.7129d43a71ad@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/7129d43a71ad87ffa6b5f37ecb8cb7f097a33c35
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libuv/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
index d1c92822e48b..d8bc57b626cb 100644
--- a/pkgs/by-name/li/libuv/package.nix
+++ b/pkgs/by-name/li/libuv/package.nix
@@ -139,6 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
         # glibc but 255 on musl, and musl's pthread types differ in size
         # from glibc's on some architectures (e.g. aarch64).
         # On 32-bit we also still use 32-bit time/offset.
+        # FIXME(time32)
         "sizeof"
       ]
       ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
