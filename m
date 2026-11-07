From: "Mark Polyakov" <mark@markasoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concord-tui: fix build by adding zstd build input
Date: Sat, 07 Nov 2026 21:57:42 +0000
Message-ID: <584711.patch.726a88b076c1@nixpkgs.nixlore.dev>
In-Reply-To: <584711@nixpkgs.nixlore.dev>
References: <584711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584711/commits/726a88b076c15f2c05db29a853a3e6c9a9d4c035
X-GitHub-Login: markasoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concord-tui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
index 7e03203d011f..dfdc0bc4a2b1 100644
--- a/pkgs/by-name/co/concord-tui/package.nix
+++ b/pkgs/by-name/co/concord-tui/package.nix
@@ -10,6 +10,7 @@
   pipewire,
   libva,
   mesa,
+  zstd,
   lib,
   stdenv,
   nix-update-script,
@@ -32,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pipewire
     libva
     mesa
+    zstd
   ];
   nativeBuildInputs = [
     cmake
