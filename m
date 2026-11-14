From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] radicle-desktop: enable structuredAttrs
Date: Sat, 14 Nov 2026 11:34:34 +0000
Message-ID: <588094.patch.079447c2adfe@nixpkgs.nixlore.dev>
In-Reply-To: <588094@nixpkgs.nixlore.dev>
References: <588094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588094/commits/079447c2adfe2afc03009df6a0432b7a8e19e232
X-GitHub-Login: Klipar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a843c275cd585c0bb16b0b80989e469d336fe1a0)
---
 pkgs/by-name/ra/radicle-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index 729fe7481b08..ba396095bc06 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -28,6 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-desktop";
   version = "0.18.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromRadicle {
     # seed.radicle.dev currently doesn't update its canonical release tags correctly
     seed = "oak.radicle.garden";
