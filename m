From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zigbee2mqtt: 2.14.3 -> 2.14.4
Date: Wed, 02 Dec 2026 10:15:17 +0000
Message-ID: <596536.patch.3fae21528dc7@nixpkgs.nixlore.dev>
In-Reply-To: <596536@nixpkgs.nixlore.dev>
References: <596536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596536/commits/3fae21528dc711fd9ba0919d4f7cc0118a06f679
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Koenkk/zigbee2mqtt/compare/2.14.3...2.14.4

Changelog: https://github.com/Koenkk/zigbee2mqtt/releases/tag/2.14.4
(cherry picked from commit 36fa1dbc31f05a5d5ec182b3822a50115d9bc501)
---
 pkgs/by-name/zi/zigbee2mqtt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zigbee2mqtt/package.nix b/pkgs/by-name/zi/zigbee2mqtt/package.nix
index 4799c576abaa..18dd831c9fbb 100644
--- a/pkgs/by-name/zi/zigbee2mqtt/package.nix
+++ b/pkgs/by-name/zi/zigbee2mqtt/package.nix
@@ -14,20 +14,20 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zigbee2mqtt";
-  version = "2.14.3";
+  version = "2.14.4";
 
   src = fetchFromGitHub {
     owner = "Koenkk";
     repo = "zigbee2mqtt";
     tag = finalAttrs.version;
-    hash = "sha256-Vz2zeVkO+L4/T1oagF6htU0oMFwJ6QrJ/WXEbYdymNQ=";
+    hash = "sha256-sLAKtCk2c3NBGCOljwZu+ikC/7VHImuok/12jGXa3d8=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10_latest;
     fetcherVersion = 4;
-    hash = "sha256-fdGPwyFR1hRJxaJRgayFLe/9xu3SkRm8fKDgSLX/wRY=";
+    hash = "sha256-nxDqMWNdjL3EUGL1vw1GQqHMnugxU1J3Xcy0jf3LuBE=";
   };
 
   nativeBuildInputs = [
