From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deck: 1.70.0 -> 1.70.1
Date: Sat, 21 Nov 2026 14:32:03 +0000
Message-ID: <591342.patch.7c4f789fa8ed@nixpkgs.nixlore.dev>
In-Reply-To: <591342@nixpkgs.nixlore.dev>
References: <591342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591342/commits/7c4f789fa8edf1be66108a293aa141c06ea4ecc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deck/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deck/package.nix b/pkgs/by-name/de/deck/package.nix
index 126f9c8d2826..dedaa496e6fa 100644
--- a/pkgs/by-name/de/deck/package.nix
+++ b/pkgs/by-name/de/deck/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "deck";
-  version = "1.70.0";
+  version = "1.70.1";
 
   src = fetchFromGitHub {
     owner = "Kong";
     repo = "deck";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a65sr6UYW3hPHThj/1/xokPN9K02A7N6fUckKTh/h2o=";
+    hash = "sha256-3HNweV7R8hN1Yvy+sjsyCilU7phGuSaTytM0Pr6ghxc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
   ];
 
   proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-jZdacu1WwLh+hWsysCbwHl8AeHCAxkUvPG1v5KsncNs=";
+  vendorHash = "sha256-nt1vmEjHt+XFINcSGxyHgb7ljA9y26bqS1/ACWjBMEw=";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd deck \
