From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tmux-sessionizer: formatting
Date: Sun, 03 Aug 2025 12:35:29 +0000
Message-ID: <430621.patch.d01b0d116a14@nixpkgs.nixlore.dev>
In-Reply-To: <430621@nixpkgs.nixlore.dev>
References: <430621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430621/commits/d01b0d116a146cdb0e9129ff495214a1d4091044
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmux-sessionizer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tm/tmux-sessionizer/package.nix b/pkgs/by-name/tm/tmux-sessionizer/package.nix
index 3a05d32d4215..45dd3160795f 100644
--- a/pkgs/by-name/tm/tmux-sessionizer/package.nix
+++ b/pkgs/by-name/tm/tmux-sessionizer/package.nix
@@ -1,12 +1,12 @@
 {
-  lib,
   fetchFromGitHub,
-  stdenv,
-  rustPlatform,
+  installShellFiles,
+  lib,
   pkg-config,
+  rustPlatform,
+  stdenv,
   testers,
   tmux-sessionizer,
-  installShellFiles,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tmux-sessionizer";
