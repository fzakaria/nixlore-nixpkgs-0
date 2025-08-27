From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-fuota-server: 3.0.0-test.4-unstable-2024-04-02 -> 3.0.0-test.4-unstable-2025-08-26
Date: Wed, 27 Aug 2025 17:34:42 +0000
Message-ID: <437593.patch.c38a8459c752@nixpkgs.nixlore.dev>
In-Reply-To: <437593@nixpkgs.nixlore.dev>
References: <437593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437593/commits/c38a8459c752e086336f5f7bfd89604870887d23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-fuota-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
index 8b7f88257f9b..d3b74572e171 100644
--- a/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
+++ b/pkgs/by-name/ch/chirpstack-fuota-server/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule rec {
   pname = "chirpstack-fuota-server";
-  version = "3.0.0-test.4-unstable-2024-04-02";
+  version = "3.0.0-test.4-unstable-2025-08-26";
 
   src = fetchFromGitHub {
     owner = "chirpstack";
     repo = "chirpstack-fuota-server";
-    rev = "6e014688cb4b2a5dc658bf7876df69a1cf3e2176";
-    hash = "sha256-ShpBUnDGaW8vbt5y1wZbedwFHPJaggPuij71l2p0a6o=";
+    rev = "0d3ce7d8d50ab8d8747d2099a2a607b0ec4e86cb";
+    hash = "sha256-OprWgex8Yzx/vElL84NlnbFwayeXhQLNVl7koZUb3hU=";
   };
 
   vendorHash = "sha256-dTmHkauFelqMo5MpB/TyK5yVax5d4/+g9twjmsRG3e0=";
