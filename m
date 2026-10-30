From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.universal-remote-card: 4.12.3 -> 4.12.4
Date: Fri, 30 Oct 2026 19:47:21 +0000
Message-ID: <581106.patch.c35e1c0f037d@nixpkgs.nixlore.dev>
In-Reply-To: <581106@nixpkgs.nixlore.dev>
References: <581106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581106/commits/c35e1c0f037d0a5473405c6b9ea5d7a66a3f5073
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../universal-remote-card/package.nix                       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
index 042b526e9bc1..8e14f56ae576 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "universal-remote-card";
-  version = "4.12.3";
+  version = "4.12.4";
 
   src = fetchFromGitHub {
     owner = "Nerwyn";
     repo = "android-tv-card";
     rev = version;
-    hash = "sha256-AR0T21elRGo0eJmngrZ1hXTmGFo3PRLeb4YeMgOI/z0=";
+    hash = "sha256-zYKQXZAv71T77E41oRmRe3Gml0aAdB7uYBxItRerXqQ=";
   };
 
-  npmDepsHash = "sha256-IxAfTfIjfpjWl+Rqcs0GzN+FWJos8gcssPLTpwOlS2A=";
+  npmDepsHash = "sha256-D6beB+o8V8KxBuBm7GzoM+FHbF5uw6mFS+qKDMK/FmQ=";
 
   installPhase = ''
     runHook preInstall
