From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] radicle-desktop: enable structuredAttrs
Date: Wed, 11 Nov 2026 09:16:07 +0000
Message-ID: <586630.patch.079447c2adfe@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/079447c2adfe2afc03009df6a0432b7a8e19e232
X-GitHub-Login: Peronia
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
