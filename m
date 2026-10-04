From: "Tygo van den Hurk" <91738110+Tygo-van-den-Hurk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsie: 5.0.0 -> 6.1.1
Date: Sun, 04 Oct 2026 20:47:14 +0000
Message-ID: <570279.patch.78b3d1115c88@nixpkgs.nixlore.dev>
In-Reply-To: <570279@nixpkgs.nixlore.dev>
References: <570279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570279/commits/78b3d1115c8875ef2836e0085e22eace7a014d77
X-GitHub-Login: Tygo-van-den-Hurk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatsie/package.nix b/pkgs/by-name/wh/whatsie/package.nix
index 7f2a6f1d8cdc..e7b547669ac4 100644
--- a/pkgs/by-name/wh/whatsie/package.nix
+++ b/pkgs/by-name/wh/whatsie/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "whatsie";
-  version = "5.0.0";
+  version = "6.1.1";
 
   src = fetchFromGitHub {
     owner = "keshavbhatt";
     repo = "whatsie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GVXwZZFfPqAmBrP95zleHc2PpMMBj/8xZdW4JpFdYVs=";
+    hash = "sha256-gQVvNQ/lS2F7AbqoJP1IwGB1BcTtIEID9iJ8pUHV2K4=";
   };
 
   buildInputs = [
