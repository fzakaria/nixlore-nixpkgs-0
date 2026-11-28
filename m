From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crates-tui: 0.1.25 -> 0.1.26
Date: Sat, 28 Nov 2026 22:48:43 +0000
Message-ID: <594763.patch.fdd6d8333b73@nixpkgs.nixlore.dev>
In-Reply-To: <594763@nixpkgs.nixlore.dev>
References: <594763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594763/commits/fdd6d8333b73562796c6ab1e38ccc72650835052
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crates-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crates-tui/package.nix b/pkgs/by-name/cr/crates-tui/package.nix
index db4a25e6cbbc..0f1758dd9f88 100644
--- a/pkgs/by-name/cr/crates-tui/package.nix
+++ b/pkgs/by-name/cr/crates-tui/package.nix
@@ -8,7 +8,7 @@
   nix-update-script,
 }:
 let
-  version = "0.1.25";
+  version = "0.1.26";
 in
 rustPlatform.buildRustPackage {
   pname = "crates-tui";
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage {
     owner = "ratatui";
     repo = "crates-tui";
     tag = "v${version}";
-    hash = "sha256-XQ19hfaCm7Ib9gPqu9mlmf3b8HgoyxLuBApaPeW53pI=";
+    hash = "sha256-XbFB2PYDfdLQEaAbtPCW/isT21HJ4l17Vmb8GxQBH6g=";
   };
 
-  cargoHash = "sha256-cGpmiUtMP/rM+712Un8GEQ51gb12maopKn0o0GTQf7M=";
+  cargoHash = "sha256-8EJ/lHE8Y9+TX8ne6bRmJEEcubjaQsZ8VsBklTv/B/Y=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
