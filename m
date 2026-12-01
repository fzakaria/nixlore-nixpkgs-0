From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rift-wm: 0.8.5 -> 0.9.0
Date: Tue, 01 Dec 2026 06:09:27 +0000
Message-ID: <595960.patch.c5f80de840ce@nixpkgs.nixlore.dev>
In-Reply-To: <595960@nixpkgs.nixlore.dev>
References: <595960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595960/commits/c5f80de840cefa542a12e5495dcd25c22cf9199b
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201060927.res-pNlX0b7EAgD0sixSfiHHCeM2PvhJ1ZfGaaTLOYM@z>

---
 pkgs/by-name/ri/rift-wm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rift-wm/package.nix b/pkgs/by-name/ri/rift-wm/package.nix
index c08c97c5e3b5..43a7e6617891 100644
--- a/pkgs/by-name/ri/rift-wm/package.nix
+++ b/pkgs/by-name/ri/rift-wm/package.nix
@@ -8,21 +8,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rift-wm";
-  version = "0.8.5";
+  version = "0.9.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "acsandmann";
     repo = "rift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5DBFfe4WIbFRg1hCg61h33QMvORrLkA6iHBSmUA2LJo=";
+    hash = "sha256-8BcnpksjZ2XdMnp4zuoHf4ppg6s2Z4ktntUG567P4hU=";
   };
 
   nativeBuildInputs = [
     apple-sdk
   ];
 
-  cargoHash = "sha256-UbXSHPfv69Pq7X/JWAwK4mf2Kx9Reap35ubgUzKrnME=";
+  cargoHash = "sha256-CyW6c0gXBvEudcNsqDVMHNXGe49+15Q6oxi39Jnu3TI=";
   useNextest = true; # CI uses nextest.
 
   passthru.updateScript = nix-update-script { };
