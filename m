From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-rest-api: 4.19.0 -> 4.20.2
Date: Sun, 01 Nov 2026 18:25:20 +0000
Message-ID: <581871.patch.2f2a891eb755@nixpkgs.nixlore.dev>
In-Reply-To: <581871@nixpkgs.nixlore.dev>
References: <581871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581871/commits/2f2a891eb7552ce5ab1299dc4d4971022f7bedc4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-rest-api/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirpstack-rest-api/package.nix b/pkgs/by-name/ch/chirpstack-rest-api/package.nix
index 64238e9b3c6d..dc7b38a4d61b 100644
--- a/pkgs/by-name/ch/chirpstack-rest-api/package.nix
+++ b/pkgs/by-name/ch/chirpstack-rest-api/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "chirpstack-rest-api";
-  version = "4.19.0";
+  version = "4.20.2";
 
   src = fetchFromGitHub {
     owner = "chirpstack";
     repo = "chirpstack-rest-api";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DOQ6S0o9kWYdIoR/SWW29hhsVJ9gKE3cRHrunhXHXJg=";
+    hash = "sha256-TiWTgZaOZv1CdKmSv7RvTroM7DerrsCwgbTZ6dUk1zs=";
   };
 
-  vendorHash = "sha256-5TEXM7sigSN6NpWUC3bv4rXhuArz1j8+R8P/arXa5rg=";
+  vendorHash = "sha256-YP9TaGFC18mnRfJwWiiptvUVSo00T1K1aaJC57urY+o=";
 
   ldflags = [
     "-s"
