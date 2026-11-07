From: "RanEigen" <153046887+RanEigen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pimsync : 0.6.0 -> 0.7.0
Date: Sat, 07 Nov 2026 16:21:02 +0000
Message-ID: <584558.patch.024e74943771@nixpkgs.nixlore.dev>
In-Reply-To: <584558@nixpkgs.nixlore.dev>
References: <584558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584558/commits/024e749437714d2e4b427cb09f25cbbe50180133
X-GitHub-Login: RanEigen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pimsync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pimsync/package.nix b/pkgs/by-name/pi/pimsync/package.nix
index c98b0048dede..21df13c954b1 100644
--- a/pkgs/by-name/pi/pimsync/package.nix
+++ b/pkgs/by-name/pi/pimsync/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pimsync";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromSourcehut {
     owner = "~whynothugo";
     repo = "pimsync";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vpmms553q1mzxfkMGEjvTddQVksEAzu50g8bVudZsXg=";
+    hash = "sha256-7/GxRkB714l/pIWlw0l0DHd2kokGa8WR6cLI+7wORMY=";
   };
 
-  cargoHash = "sha256-UwfsLEmeSINPDR4VK4P+z4R5VU20RoWUEFC+hRG7TiA=";
+  cargoHash = "sha256-iSg+iBlgi2GC/KWlau3lhGaEyJ1ovAxG2B1ALm8d2wE=";
 
   env.PIMSYNC_VERSION = finalAttrs.version;
 
