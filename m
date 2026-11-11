From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bark-wallet: 0.7.1 -> 0.8.1
Date: Wed, 11 Nov 2026 19:20:28 +0000
Message-ID: <586871.patch.04de9dbb1a9e@nixpkgs.nixlore.dev>
In-Reply-To: <586871@nixpkgs.nixlore.dev>
References: <586871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586871/commits/04de9dbb1a9eddaa28220c8e028b96e35b455638
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bark-wallet/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ba/bark-wallet/package.nix b/pkgs/by-name/ba/bark-wallet/package.nix
index 713acf0bb5ab..a54445730c2e 100644
--- a/pkgs/by-name/ba/bark-wallet/package.nix
+++ b/pkgs/by-name/ba/bark-wallet/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bark-wallet";
-  version = "0.7.1";
+  version = "0.8.1";
 
   __structuredAttrs = true;
 
@@ -20,15 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ark-bitcoin";
     repo = "bark";
     tag = "bark-${finalAttrs.version}";
-    hash = "sha256-nHoMhOqAVPjMePqKrJLuZxBIjHstA+AHLc0b/T/pnfQ=";
+    hash = "sha256-Pok3NkMZNyv6AoyVJHPt21lQ+8rB7BDk92NEzexnpqw=";
   };
 
-  cargoHash = "sha256-Wsr4QIjY6HWvIW5y4H4p0rGllP9cQF0kHlw12kPLstM=";
-
-  # Disable barkd's default Swagger UI feature, whose build script downloads
-  # web assets. Re-enable native TLS roots, the other bark-cli default feature.
-  buildNoDefaultFeatures = true;
-  buildFeatures = [ "bark-cli/tls-native-roots" ];
+  cargoHash = "sha256-t+OoOT0qotPQ6AtK8K4cVl2ASnKIIvgsCx2y62BzeuU=";
 
   cargoBuildFlags = [
     "--package=bark-cli"
