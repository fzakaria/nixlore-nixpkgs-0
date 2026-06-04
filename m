From: "Salva" <salva.hg01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] cosmic-settings: 1.0.13 -> 1.0.15
Date: Thu, 04 Jun 2026 02:48:32 +0000
Message-ID: <527825.patch.c9001190a869@nixpkgs.nixlore.dev>
In-Reply-To: <527825@nixpkgs.nixlore.dev>
References: <527825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527825/commits/c9001190a8697f08e7c07df1514d5df1cd0ded1e
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-settings/compare/epoch-1.0.13...epoch-1.0.15
---
 pkgs/by-name/co/cosmic-settings/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-settings/package.nix b/pkgs/by-name/co/cosmic-settings/package.nix
index 661104987af5..2d671646eaef 100644
--- a/pkgs/by-name/co/cosmic-settings/package.nix
+++ b/pkgs/by-name/co/cosmic-settings/package.nix
@@ -27,17 +27,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-settings";
-  version = "1.0.13";
+  version = "1.0.15";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-settings";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-idENXrYf92iVuw2Gb+8725nXfSNKoFMraDRaC+KcE0o=";
+    hash = "sha256-pitNbqLLU/F+kJ/nfS8R5yx2UxkTHZ0Pfte2NQTo9VA=";
   };
 
-  cargoHash = "sha256-O6d47H+vcSn9G6EIMpSshfL+cBJWZMYXHHKsu2n/huk=";
+  cargoHash = "sha256-F4eyXLVlxcVpo/EcpClRlhEgAinU3X2dFjVLtI22a8g=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
