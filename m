From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacetimedb: 2.8.3 -> 2.10.0
Date: Tue, 08 Sep 2026 12:40:10 +0000
Message-ID: <561249.patch.616e1357eee9@nixpkgs.nixlore.dev>
In-Reply-To: <561249@nixpkgs.nixlore.dev>
References: <561249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561249/commits/616e1357eee934af955975ff5fd6c85b01893013
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/clockworklabs/SpacetimeDB/releases/tag/v2.9.0
https://github.com/clockworklabs/SpacetimeDB/releases/tag/v2.10.0
---
 pkgs/by-name/sp/spacetimedb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index a4cd63d42509..7559dbc35583 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -15,16 +15,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
-  version = "2.8.3";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "clockworklabs";
     repo = "spacetimedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RlTzuItgepuHD3sWVF+twLlma460JGAHuvT67MtsmAM=";
+    hash = "sha256-9gFzdJrR/iYnsrQkK0+an26ueWBbxwVjredn5DvYX08=";
   };
 
-  cargoHash = "sha256-j5+ueZG39oP7D/vn2gYOsAWGKaO/WtQOHLczSRN6WrA=";
+  cargoHash = "sha256-YXpH78qACP/PCBY0Qc5fuDuwl4iv4mA03uo5agxRELY=";
 
   nativeBuildInputs = [
     pkg-config
