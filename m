From: "Jens Getreu" <getreu@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpnote: 1.27.4 -> 1.27.5
Date: Sat, 21 Nov 2026 15:42:09 +0000
Message-ID: <591365.patch.fd454fab3da4@nixpkgs.nixlore.dev>
In-Reply-To: <591365@nixpkgs.nixlore.dev>
References: <591365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591365/commits/fd454fab3da4afbe5f4f6c5d4aab2682f68c1ab8
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpnote/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tp/tpnote/package.nix b/pkgs/by-name/tp/tpnote/package.nix
index 967e85476cb3..c39a0cfb4268 100644
--- a/pkgs/by-name/tp/tpnote/package.nix
+++ b/pkgs/by-name/tp/tpnote/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tpnote";
-  version = "1.27.4";
+  version = "1.27.5";
 
   src = fetchFromGitHub {
     owner = "getreu";
     repo = "tp-note";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1xrsQGhAsql/BOAX1tGb4WMkvBhKcFWlf0otdTXijmE=";
+    hash = "sha256-49DPpoGeeeo/8brcABsMjOngnZal7pengdfQfxpg3M0=";
   };
 
-  cargoHash = "sha256-62cNikbMHj5Bg3l6pvjhi04huU92xP2WSk23EboY2UA=";
+  cargoHash = "sha256-cG6qvp6SYojaDKAWud/HFy/e1kvEwo6RWoikf6asDIE=";
 
   nativeBuildInputs = [
     cmake
