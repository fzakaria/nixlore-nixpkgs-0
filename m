From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radicle-desktop: enable structuredAttrs
Date: Mon, 09 Nov 2026 13:45:16 +0000
Message-ID: <585471.patch.079447c2adfe@nixpkgs.nixlore.dev>
In-Reply-To: <585471@nixpkgs.nixlore.dev>
References: <585471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585471/commits/079447c2adfe2afc03009df6a0432b7a8e19e232
X-GitHub-Login: nixpkgs-ci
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
