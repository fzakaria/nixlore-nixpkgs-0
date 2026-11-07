From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weechat-matrix-rs: add missing dependency
Date: Sat, 07 Nov 2026 14:59:20 +0000
Message-ID: <584526.patch.880ae7ecdf20@nixpkgs.nixlore.dev>
In-Reply-To: <584526@nixpkgs.nixlore.dev>
References: <584526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584526/commits/880ae7ecdf2084651513e6b33c40ad1e7b37c2d4
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weechat-matrix-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/we/weechat-matrix-rs/package.nix b/pkgs/by-name/we/weechat-matrix-rs/package.nix
index 9d7e595af0e6..947cde7b0195 100644
--- a/pkgs/by-name/we/weechat-matrix-rs/package.nix
+++ b/pkgs/by-name/we/weechat-matrix-rs/package.nix
@@ -7,6 +7,7 @@
   weechat,
   openssl,
   sqlite,
+  zstd,
   runCommand,
 }:
 
@@ -32,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     weechat
     openssl
     sqlite
+    zstd
   ];
 
   postInstall = ''
