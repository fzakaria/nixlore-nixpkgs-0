From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.universal-remote-card: 4.12.4 -> 4.12.5
Date: Wed, 11 Nov 2026 12:14:02 +0000
Message-ID: <586692.patch.88100441993f@nixpkgs.nixlore.dev>
In-Reply-To: <586692@nixpkgs.nixlore.dev>
References: <586692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586692/commits/88100441993fee78bd8f5fc3db5694c9fe8e6081
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../universal-remote-card/package.nix                       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
index 8e14f56ae576..736454729051 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "universal-remote-card";
-  version = "4.12.4";
+  version = "4.12.5";
 
   src = fetchFromGitHub {
     owner = "Nerwyn";
     repo = "android-tv-card";
     rev = version;
-    hash = "sha256-zYKQXZAv71T77E41oRmRe3Gml0aAdB7uYBxItRerXqQ=";
+    hash = "sha256-bX17iXBGZxl0VsGAHdq5wCgLpS5jx3fKdmD3fhHvOmk=";
   };
 
-  npmDepsHash = "sha256-D6beB+o8V8KxBuBm7GzoM+FHbF5uw6mFS+qKDMK/FmQ=";
+  npmDepsHash = "sha256-hJgAdsVieXi8yCvbn56js125sm1oM+5MQIVUuPakGhQ=";
 
   installPhase = ''
     runHook preInstall
