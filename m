From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-machete: 0.10.0 -> 0.10.1
Date: Thu, 26 Nov 2026 13:56:06 +0000
Message-ID: <593646.patch.f6dee2cfbe6f@nixpkgs.nixlore.dev>
In-Reply-To: <593646@nixpkgs.nixlore.dev>
References: <593646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593646/commits/f6dee2cfbe6f32475038ea8620c9fe9872f7fa91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-machete/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-machete/package.nix b/pkgs/by-name/ca/cargo-machete/package.nix
index cab80be7be34..4b4b9c7e7983 100644
--- a/pkgs/by-name/ca/cargo-machete/package.nix
+++ b/pkgs/by-name/ca/cargo-machete/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-machete";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "bnjbvr";
     repo = "cargo-machete";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WuqDppm5l5izMBJ+QXiwv5aSz36nfp/MpW6GM3tMnYo=";
+    hash = "sha256-EwfyIqwoZgxBPrC7OItztT3HWJyls1N/4r05AcC1334=";
   };
 
-  cargoHash = "sha256-G0O0iZ+PNBEza7NFdPSRleOy0mypepzXXm+V4zA1+Bo=";
+  cargoHash = "sha256-Fnje7FbIbfVFpb+UvyKN2P7aoxUGLrmTPsea6nbM8I8=";
 
   # tests require internet access
   doCheck = false;
