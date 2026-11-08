From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] river-channel: use zig_0_17 explicitly
Date: Sun, 08 Nov 2026 15:35:34 +0000
Message-ID: <584978.patch.646d91f78ad1@nixpkgs.nixlore.dev>
In-Reply-To: <584978@nixpkgs.nixlore.dev>
References: <584978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584978/commits/646d91f78ad1ca663d5ddbe659c913d898ce33c4
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-channel/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
index 1cd897ccfec1..88f7361d90ca 100644
--- a/pkgs/by-name/ri/river-channel/package.nix
+++ b/pkgs/by-name/ri/river-channel/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromCodeberg,
-  zig,
+  zig_0_17,
   pkg-config,
   wayland-scanner,
   wayland-protocols,
@@ -12,6 +12,9 @@
   nix-update-script,
 }:
 
+let
+  zig = zig_0_17;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "river-channel";
   version = "0.5.2";
