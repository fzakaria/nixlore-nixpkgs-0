From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaak: fix build with sys libs
Date: Sun, 08 Nov 2026 21:02:12 +0000
Message-ID: <585106.patch.21ec52a4a1d9@nixpkgs.nixlore.dev>
In-Reply-To: <585106@nixpkgs.nixlore.dev>
References: <585106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585106/commits/21ec52a4a1d95a80bb02ad2e56cf91af469c68fb
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode 2 (DeepSeek V4.1 Flash Free)
---
 pkgs/by-name/ya/yaak/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
index 9657b9315734..b3460615f7af 100644
--- a/pkgs/by-name/ya/yaak/package.nix
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -12,6 +12,8 @@
   glib,
   gtk3,
   openssl,
+  libgit2,
+  sqlite,
   pango,
   cairo,
   pixman,
@@ -78,6 +80,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib
     gtk3
     openssl
+    libgit2
+    sqlite
     pango
     cairo
     pixman
