From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-pretty: 0.3.0 -> 0.3.1
Date: Sat, 17 Oct 2026 20:30:44 +0000
Message-ID: <575383.patch.4a2a5173f341@nixpkgs.nixlore.dev>
In-Reply-To: <575383@nixpkgs.nixlore.dev>
References: <575383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575383/commits/4a2a5173f341e5fdeec04b3d2732ed4403db59a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-pretty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-pretty/package.nix b/pkgs/by-name/ca/cargo-pretty/package.nix
index a52fa0d0b460..f1bfe70e9720 100644
--- a/pkgs/by-name/ca/cargo-pretty/package.nix
+++ b/pkgs/by-name/ca/cargo-pretty/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-pretty";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "romancitodev";
     repo = "cargo-pretty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6Nv/Yo2Z10YbEnqYGWwN3AxnJfv1aXPvn/JAcZ87Y4k=";
+    hash = "sha256-AyvGh1sG+WIB/WVnDAt23lQz3IjoA1KU9FHdOT2c6XY=";
   };
 
-  cargoHash = "sha256-d9u8pyxzx+SNvQiCobTMul+KSuXMkGc//GAtBKIWd6k=";
+  cargoHash = "sha256-zsADWe67rjkcXTwNPFMu+k8zEgdudca8cdX4N6vVECY=";
 
   __structuredAttrs = true;
 
