From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.sonos-card: 10.11.0 -> 10.11.2
Date: Fri, 04 Dec 2026 03:06:28 +0000
Message-ID: <597313.patch.68fcf5def19f@nixpkgs.nixlore.dev>
In-Reply-To: <597313@nixpkgs.nixlore.dev>
References: <597313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597313/commits/68fcf5def19f907476de2e0a535211eeed099a4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/sonos-card/package.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
index da2066139545..15299a8284a6 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "sonos-card";
-  version = "10.11.0";
+  version = "10.11.2";
 
   src = fetchFromGitHub {
     owner = "punxaphil";
     repo = "custom-sonos-card";
     tag = "v${version}";
-    hash = "sha256-sd0hZ6qY4XuVBkJfN8lt0U9SHEuWwYdaTkrZ2pxE75A=";
+    hash = "sha256-0esc012/geO1aWAhzQmTrM6N+hFyjm2zv9yAY5Kin7o=";
   };
 
   postPatch = ''
@@ -21,7 +21,7 @@ buildNpmPackage rec {
       --replace-fail "&& bash create-dist-maxi-media-player.sh" ""
   '';
 
-  npmDepsHash = "sha256-5n4qO9jdN1mZ7yoDAKHyvtXgntaSKv+PBmDL8vZcfCo=";
+  npmDepsHash = "sha256-u41YRqNXk+BvrZkCZjjMLl3yYJidDcELjeA3mgAnt5A=";
 
   installPhase = ''
     runHook preInstall
