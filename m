From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] radicle-desktop: fetch from seed.radicle.dev
Date: Fri, 13 Nov 2026 14:51:22 +0000
Message-ID: <587714.patch.93be91cf4d1a@nixpkgs.nixlore.dev>
In-Reply-To: <587714@nixpkgs.nixlore.dev>
References: <587714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587714/commits/93be91cf4d1a4ab9497c4a4e0bcc237eaa74a164
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-desktop/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index 2b7e5eb54bbc..70f4c46f00fa 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -33,8 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchFromRadicle {
-    # seed.radicle.dev currently doesn't update its canonical release tags correctly
-    seed = "oak.radicle.garden";
+    seed = "seed.radicle.dev";
     repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
     tag = "releases/desktop/${finalAttrs.version}";
     nonConeMode = true;
