From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windmill: use system libraries
Date: Wed, 11 Nov 2026 14:46:27 +0000
Message-ID: <586756.patch.ef158c7d607d@nixpkgs.nixlore.dev>
In-Reply-To: <586756@nixpkgs.nixlore.dev>
References: <586756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586756/commits/ef158c7d607dd82035a61f2cd6c1e420ade52219
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the following system libraries:
- aws-lc
- oniguruma
- rust-jemalloc-sys
- zstd
---
 pkgs/by-name/wi/windmill/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
index 9be34416db63..408e4fd1b233 100644
--- a/pkgs/by-name/wi/windmill/package.nix
+++ b/pkgs/by-name/wi/windmill/package.nix
@@ -31,6 +31,10 @@
   libxml2,
   xmlsec,
   libxslt,
+  aws-lc,
+  oniguruma,
+  rust-jemalloc-sys,
+  zstd,
   flock,
   powershell,
   uv,
@@ -158,6 +162,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxml2
     xmlsec
     libxslt
+    aws-lc
+    oniguruma
+    rust-jemalloc-sys
+    zstd
   ];
 
   nativeBuildInputs = [
