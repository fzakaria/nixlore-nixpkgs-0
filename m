From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frawk: use system jemalloc
Date: Sun, 08 Nov 2026 12:10:44 +0000
Message-ID: <584920.patch.a5fb6c9c2205@nixpkgs.nixlore.dev>
In-Reply-To: <584920@nixpkgs.nixlore.dev>
References: <584920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584920/commits/a5fb6c9c22050510a07b2c5d7a5f66ad8611e111
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/fr/frawk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/frawk/package.nix b/pkgs/by-name/fr/frawk/package.nix
index 5f25e99c0623..38cad6372db5 100644
--- a/pkgs/by-name/fr/frawk/package.nix
+++ b/pkgs/by-name/fr/frawk/package.nix
@@ -4,6 +4,7 @@
   fetchCrate,
   libxml2,
   ncurses,
+  rust-jemalloc-sys,
   zlib,
   features ? [
     "use_jemalloc"
@@ -37,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libxml2
     ncurses
+    rust-jemalloc-sys
     zlib
   ];
 
