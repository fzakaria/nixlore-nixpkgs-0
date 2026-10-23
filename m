From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] voicevox-core: 0.16.2 -> 0.17.0
Date: Fri, 23 Oct 2026 15:36:53 +0000
Message-ID: <577922.patch.1fe33549391b@nixpkgs.nixlore.dev>
In-Reply-To: <577922@nixpkgs.nixlore.dev>
References: <577922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577922/commits/1fe33549391bfac0eda8442324cf6dde990fff32
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voicevox-core/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vo/voicevox-core/package.nix b/pkgs/by-name/vo/voicevox-core/package.nix
index 424e95571834..dc2c1c8b8757 100644
--- a/pkgs/by-name/vo/voicevox-core/package.nix
+++ b/pkgs/by-name/vo/voicevox-core/package.nix
@@ -24,17 +24,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Update only together with voicevox and voicevox-engine
   # nixpkgs-update: no auto update
-  version = "0.16.2";
-  passthru.modelVersion = "0.16.4";
+  version = "0.17.0";
+  passthru.modelVersion = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "VOICEVOX";
     repo = "voicevox_core";
     tag = finalAttrs.version;
-    hash = "sha256-aRy9x6IzFDwL4HjhCW705LpkZ13/SJ25h45XbbXciy0=";
+    hash = "sha256-I3GIvksXYMcSFjmPzTvRCLjVEbbcSvYMhGoN4k/vhRA=";
   };
 
-  cargoHash = "sha256-8udiXUZGn3ZT7RvmZd/F5tLsCKi5QLPG3pzv7LFyLvQ=";
+  cargoHash = "sha256-gSPnZuUHPZrjSck38OdD0oU3Rvvv+iSe7vwHrlk9SSk=";
 
   postPatch = ''
     cp -r --no-preserve=all ${openjtalk-src} ./openjtalk
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       owner = "VOICEVOX";
       repo = "voicevox_vvm";
       tag = finalAttrs.passthru.modelVersion;
-      hash = "sha256-/NU9CZcb+gHXHeno3NLF0EgPLw+6f8XyiAE2b9XJmuE=";
+      hash = "sha256-GmXsBiUsdVSenSR02gP9ouDM3FAdrt+fYTUbVZmcPLI=";
     };
 
     nativeBuildInputs = [ python3 ];
