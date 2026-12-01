From: "Jens Getreu" <getreu@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpnote: 1.27.5 -> 1.27.6
Date: Tue, 01 Dec 2026 23:08:56 +0000
Message-ID: <596325.patch.cf2b4283a943@nixpkgs.nixlore.dev>
In-Reply-To: <596325@nixpkgs.nixlore.dev>
References: <596325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596325/commits/cf2b4283a943ac9036cd35c1c166864ab5d08141
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ea921dc7563dc75f607cb9dc37321f6b2a60d23e)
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
