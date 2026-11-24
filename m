From: "Jens Getreu" <getreu@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpnote: 1.27.5 -> 1.27.6
Date: Tue, 24 Nov 2026 00:06:03 +0000
Message-ID: <592335.patch.ea921dc7563d@nixpkgs.nixlore.dev>
In-Reply-To: <592335@nixpkgs.nixlore.dev>
References: <592335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592335/commits/ea921dc7563dc75f607cb9dc37321f6b2a60d23e
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpnote/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tp/tpnote/package.nix b/pkgs/by-name/tp/tpnote/package.nix
index c39a0cfb4268..c5b328a3bba2 100644
--- a/pkgs/by-name/tp/tpnote/package.nix
+++ b/pkgs/by-name/tp/tpnote/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tpnote";
-  version = "1.27.5";
+  version = "1.27.6";
 
   src = fetchFromGitHub {
     owner = "getreu";
     repo = "tp-note";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-49DPpoGeeeo/8brcABsMjOngnZal7pengdfQfxpg3M0=";
+    hash = "sha256-Uz/q/jFGYiJnnSlM7hNC39mHP1UUYaF2DnQO8zzeaxs=";
   };
 
-  cargoHash = "sha256-cG6qvp6SYojaDKAWud/HFy/e1kvEwo6RWoikf6asDIE=";
+  cargoHash = "sha256-EKNy6UYcWyKZOIulLLQIIva/OhMUaD1NhtWN0soa8ZE=";
 
   nativeBuildInputs = [
     cmake
