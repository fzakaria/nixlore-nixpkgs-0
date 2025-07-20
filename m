From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pico-sdk: 2.1.1 -> 2.1.1-correct-picotool
Date: Sun, 20 Jul 2025 01:41:14 +0000
Message-ID: <426800.patch.fe7726c938b3@nixpkgs.nixlore.dev>
In-Reply-To: <426800@nixpkgs.nixlore.dev>
References: <426800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426800/commits/fe7726c938b3a523892bdfbd0d0d35eea4fd0042
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pico-sdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pico-sdk/package.nix b/pkgs/by-name/pi/pico-sdk/package.nix
index 0835ad2111ca..5de155e95975 100644
--- a/pkgs/by-name/pi/pico-sdk/package.nix
+++ b/pkgs/by-name/pi/pico-sdk/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pico-sdk";
-  version = "2.1.1";
+  version = "2.1.1-correct-picotool";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
       if withSubmodules then
         "sha256-8ru1uGjs11S2yQ+aRAvzU53K8mreZ+CC3H+ijfctuqg="
       else
-        "sha256-epO7yw6/21/ess3vMCkXvXEqAn6/4613zmH/hbaBbUw=";
+        "sha256-GDtUXUZMfbMcfUnIcmTdh/g5zdBXaElRkt4ceAu0hFA=";
   };
 
   nativeBuildInputs = [ cmake ];
