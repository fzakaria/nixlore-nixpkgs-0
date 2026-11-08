From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ciel: use system zstd
Date: Sun, 08 Nov 2026 09:43:28 +0000
Message-ID: <584882.patch.334afc1c2939@nixpkgs.nixlore.dev>
In-Reply-To: <584882@nixpkgs.nixlore.dev>
References: <584882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584882/commits/334afc1c293994538898f840e636fa97489906ac
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #570944.

ZHF: #584347
---
 pkgs/by-name/ci/ciel/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ci/ciel/package.nix b/pkgs/by-name/ci/ciel/package.nix
index 3abf291d0f29..7a3d066d4623 100644
--- a/pkgs/by-name/ci/ciel/package.nix
+++ b/pkgs/by-name/ci/ciel/package.nix
@@ -11,6 +11,7 @@
   rustPlatform,
   systemdLibs,
   xz,
+  zstd,
   zlib,
 }:
 
@@ -42,6 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libssh2
     libgit2
     xz
+    zstd
     zlib
   ];
 
