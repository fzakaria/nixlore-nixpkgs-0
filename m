From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.sonos-card: 10.10.3 -> 10.11.0
Date: Fri, 27 Nov 2026 14:30:56 +0000
Message-ID: <594195.patch.28b87db7e1c2@nixpkgs.nixlore.dev>
In-Reply-To: <594195@nixpkgs.nixlore.dev>
References: <594195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594195/commits/28b87db7e1c24a07725f28a43f70a96a9a1e03c9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/punxaphil/custom-sonos-card/compare/v10.10.3...v10.11.0

Changelog: https://github.com/punxaphil/custom-sonos-card/releases/tag/v10.11.0
---
 .../custom-lovelace-modules/sonos-card/package.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
index 775ee93e2550..da2066139545 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "sonos-card";
-  version = "10.10.3";
+  version = "10.11.0";
 
   src = fetchFromGitHub {
     owner = "punxaphil";
     repo = "custom-sonos-card";
     tag = "v${version}";
-    hash = "sha256-CowekCBpX7mVsRvmkGUKcFd0SNkY8Gxa0SOcqiavnBI=";
+    hash = "sha256-sd0hZ6qY4XuVBkJfN8lt0U9SHEuWwYdaTkrZ2pxE75A=";
   };
 
   postPatch = ''
@@ -21,7 +21,7 @@ buildNpmPackage rec {
       --replace-fail "&& bash create-dist-maxi-media-player.sh" ""
   '';
 
-  npmDepsHash = "sha256-m89DTxKRMjLtExVe+MX2BZ6VUw0Bq4kBSpcekavLp7M=";
+  npmDepsHash = "sha256-5n4qO9jdN1mZ7yoDAKHyvtXgntaSKv+PBmDL8vZcfCo=";
 
   installPhase = ''
     runHook preInstall
