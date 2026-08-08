From: "Evgenii Gorchakov" <evgorchakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: add map_view feature
Date: Sat, 08 Aug 2026 19:32:08 +0000
Message-ID: <550572.patch.45358cf7945b@nixpkgs.nixlore.dev>
In-Reply-To: <550572@nixpkgs.nixlore.dev>
References: <550572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550572/commits/45358cf7945b4fcfae88537a725795eedc651224
X-GitHub-Login: egorchakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rerun/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 76f68ffc0857..28945a33e908 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -78,6 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures = [
     "native_viewer"
     "web_viewer"
+    "map_view"
     "nasm"
   ];
 
