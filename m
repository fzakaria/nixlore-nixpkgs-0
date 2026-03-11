From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shticker-book-unwritten: 1.2.0 -> 1.3.0
Date: Wed, 11 Mar 2026 09:45:04 +0000
Message-ID: <498787.patch.1afe4f92d075@nixpkgs.nixlore.dev>
In-Reply-To: <498787@nixpkgs.nixlore.dev>
References: <498787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498787/commits/1afe4f92d075cf5f6cab7cf9813802287a4f3691
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shticker-book-unwritten/package.nix   | 2 --
 pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix | 6 +++---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/shticker-book-unwritten/package.nix b/pkgs/by-name/sh/shticker-book-unwritten/package.nix
index 658926290fae..83eb804840c2 100644
--- a/pkgs/by-name/sh/shticker-book-unwritten/package.nix
+++ b/pkgs/by-name/sh/shticker-book-unwritten/package.nix
@@ -4,9 +4,7 @@
   lib,
 }:
 let
-
   shticker-book-unwritten-unwrapped = callPackage ./unwrapped.nix { };
-
 in
 buildFHSEnv {
   pname = "shticker_book_unwritten";
diff --git a/pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix b/pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix
index 2378fd45bb11..68ff04dc45c0 100644
--- a/pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix
+++ b/pkgs/by-name/sh/shticker-book-unwritten/unwrapped.nix
@@ -7,15 +7,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "shticker-book-unwritten";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchCrate {
     inherit (finalAttrs) version;
     crateName = "shticker_book_unwritten";
-    hash = "sha256-jI2uL8tMUmjZ5jPkCV2jb98qtKwi9Ti4NVCPfuO3iB4=";
+    hash = "sha256-ncS0vn89PEYA7aRzXEfJMa2UR1EH31eka7BdksnGHtw=";
   };
 
-  cargoHash = "sha256-0eumZoAL8/nkeFS+sReCAYKHiXiqZHfdC/9Ao5U6/SQ=";
+  cargoHash = "sha256-6n3IsuLWnOef5bPm/i+BjWX+zQElBorr1qy/z+c+5jM=";
 
   nativeBuildInputs = [ pkg-config ];
 
