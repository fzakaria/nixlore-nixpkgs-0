From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nushellPlugins.bson: 26.1130.0 -> 26.1150.0
Date: Thu, 08 Oct 2026 21:13:29 +0000
Message-ID: <571876.patch.e0303ad794ec@nixpkgs.nixlore.dev>
In-Reply-To: <571876@nixpkgs.nixlore.dev>
References: <571876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571876/commits/e0303ad794ec2e9a84555e4ecf8a8ddff0913501
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/bson/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/bson/package.nix b/pkgs/by-name/nu/nushell/plugins/bson/package.nix
index 56cae445a7e7..8c02f89a2fe5 100644
--- a/pkgs/by-name/nu/nushell/plugins/bson/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/bson/package.nix
@@ -9,16 +9,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_bson";
   # NOTE: v26.1140.0 does not build: its Cargo.toml requires nu-plugin ^0.114.0
   # while its Cargo.lock still pins 0.113.1.
-  version = "26.1130.0";
+  version = "26.1150.0";
 
   src = fetchFromGitHub {
     owner = "Kissaki";
     repo = "nu_plugin_bson";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H+pgAckWFW/jPnIL6i90BBothX5zT3/hbcDhmdvdZmY=";
+    hash = "sha256-ZStHZ8WL2zYTNVH+iq2jIKfXIoaS/2rPfyfHu5MdN98=";
   };
 
-  cargoHash = "sha256-aGUlItPfrr3Uz/t1XEXBtGM285up3A5Wva1QMKwBrg0=";
+  cargoHash = "sha256-mWqcyCZg/u6ymr7p1KIMbls6Nn6DA9LJ3pr3WIt3g3Q=";
 
   nativeBuildInputs = [ rustPlatform.bindgenHook ];
 
