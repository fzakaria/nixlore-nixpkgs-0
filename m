From: "Carl Richard Theodor Schneider" <dev.github@crtified.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rlottie: 0.2-unstable-2026-09-01 -> 0.2-unstable-2026-09-11
Date: Wed, 16 Sep 2026 20:38:48 +0000
Message-ID: <564018.patch.16bab780fb17@nixpkgs.nixlore.dev>
In-Reply-To: <564018@nixpkgs.nixlore.dev>
References: <564018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564018/commits/16bab780fb1755d602e0a2045e9c0f3f5c8bde57
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f68cde7e9495dd92b4cde2d6b5d1e0a3ab46ec85)
---
 pkgs/by-name/rl/rlottie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rl/rlottie/package.nix b/pkgs/by-name/rl/rlottie/package.nix
index ee883a52fc86..fb0031f3a7a2 100644
--- a/pkgs/by-name/rl/rlottie/package.nix
+++ b/pkgs/by-name/rl/rlottie/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "rlottie";
-  version = "0.2-unstable-2026-09-01";
+  version = "0.2-unstable-2026-09-11";
 
   src = fetchFromGitHub {
     owner = "Samsung";
     repo = "rlottie";
-    rev = "25648aef19187b3f87f4d9420b8d761453ad4630";
-    hash = "sha256-sLjunpnQh1HCy5VLB8EpCTaGuBRPGCLhDovTzAAjAK0=";
+    rev = "683bbaa39dd0d366cf6b4bc300b4dfbee677ea6b";
+    hash = "sha256-4XP/bqMWgJW/XbR0rb8N3U5YMpXhwaQ6oQG9+7Jw5bs=";
   };
 
   nativeBuildInputs = [
