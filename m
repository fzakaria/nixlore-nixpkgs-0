From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] cosmic-applets: 1.11.0 -> 1.12.0
Date: Sun, 29 Nov 2026 00:09:20 +0000
Message-ID: <594799.patch.baa0b4181e21@nixpkgs.nixlore.dev>
In-Reply-To: <594799@nixpkgs.nixlore.dev>
References: <594799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594799/commits/baa0b4181e212ad1a4b01a97f0ee8411785c3803
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-applets/compare/epoch-1.11.0...epoch-1.12.0
---
 pkgs/by-name/co/cosmic-applets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
index 33be93925266..0623ed1ce9a7 100644
--- a/pkgs/by-name/co/cosmic-applets/package.nix
+++ b/pkgs/by-name/co/cosmic-applets/package.nix
@@ -21,17 +21,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-applets";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-applets";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-wEVchAWTg91cKbNUTJSoGi6Wp+lmUASoyr9DKAlKsxc=";
+    hash = "sha256-cKomlz+eeMpvF26GhZyK1bO1SF/lI8sCs18li/XSMNk=";
   };
 
-  cargoHash = "sha256-/+ozs3YJEMdPdvOJumufX6/jGCq9N5W8H01Ridn5hfU=";
+  cargoHash = "sha256-F/wTGZH7ojnw39pu0sAMXlE+AN4rcCDmQMhxshtgXk4=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
