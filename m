From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-machete: 0.9.2 -> 0.10.0
Date: Sat, 14 Nov 2026 21:31:27 +0000
Message-ID: <588359.patch.1f09c2054725@nixpkgs.nixlore.dev>
In-Reply-To: <588359@nixpkgs.nixlore.dev>
References: <588359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588359/commits/1f09c20547252d369fd8bc24a51de09d78fdc909
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-machete/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-machete/package.nix b/pkgs/by-name/ca/cargo-machete/package.nix
index 67414e03e81c..cab80be7be34 100644
--- a/pkgs/by-name/ca/cargo-machete/package.nix
+++ b/pkgs/by-name/ca/cargo-machete/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-machete";
-  version = "0.9.2";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "bnjbvr";
     repo = "cargo-machete";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vC7Oj42GU7YlNtP+TUp+4LH2gxGk55RZ5cOLRaiEQ3w=";
+    hash = "sha256-WuqDppm5l5izMBJ+QXiwv5aSz36nfp/MpW6GM3tMnYo=";
   };
 
-  cargoHash = "sha256-cmOMWJOSJxhjXVdwVdDnTORJRSZcQ8kdDUTJaIy8dbk=";
+  cargoHash = "sha256-G0O0iZ+PNBEza7NFdPSRleOy0mypepzXXm+V4zA1+Bo=";
 
   # tests require internet access
   doCheck = false;
