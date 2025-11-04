From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] librespot-ma: 0.6.0-unstable-2025-08-10 -> 0.7.1-unstable-2025-11-06
Date: Tue, 04 Nov 2025 15:08:18 +0000
Message-ID: <458500.patch.47a8e5ff8b23@nixpkgs.nixlore.dev>
In-Reply-To: <458500@nixpkgs.nixlore.dev>
References: <458500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458500/commits/47a8e5ff8b23725d80854320357a853232e59f4c
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/music-assistant/librespot/compare/accecb60a16334013c0c99a5ded553794ee871b7...2af61256649d6c1ed149791a53a20a595b617704
---
 pkgs/by-name/li/librespot-ma/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/librespot-ma/package.nix b/pkgs/by-name/li/librespot-ma/package.nix
index f5e86091c206..dd1f8160d429 100644
--- a/pkgs/by-name/li/librespot-ma/package.nix
+++ b/pkgs/by-name/li/librespot-ma/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "librespot-ma";
-  version = "0.6.0-unstable-2025-08-10";
+  version = "0.7.1-unstable-2025-11-06";
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "librespot";
-    rev = "accecb60a16334013c0c99a5ded553794ee871b7";
-    hash = "sha256-vPiI8llXB6+ahX+iad/Ut81D3iZcTSVmYGDXXwApk/w=";
+    rev = "2af61256649d6c1ed149791a53a20a595b617704";
+    hash = "sha256-sarxS6YArK5luX4TRXJUKhreMqhZbsS/3fCVWHxPNpY=";
   };
 
-  cargoHash = "sha256-Lujz2revTAok9B0hzdl8NVQ5XMRY9ACJzoQHIkIgKMg=";
+  cargoHash = "sha256-CI2BFmQNK1+J2qaKg6u6WM83jwBuWjeh9dROnrF3Kv0=";
 
   nativeBuildInputs = [
     pkg-config
