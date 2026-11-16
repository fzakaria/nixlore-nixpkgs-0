From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerogramme: 0.5.1 -> 0.6.0
Date: Mon, 16 Nov 2026 20:01:25 +0000
Message-ID: <589149.patch.b309b4296d17@nixpkgs.nixlore.dev>
In-Reply-To: <589149@nixpkgs.nixlore.dev>
References: <589149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589149/commits/b309b4296d17c682153ed473d0ad864acf8e4f40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerogramme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ae/aerogramme/package.nix b/pkgs/by-name/ae/aerogramme/package.nix
index 42a17c87538f..b96597d60de2 100644
--- a/pkgs/by-name/ae/aerogramme/package.nix
+++ b/pkgs/by-name/ae/aerogramme/package.nix
@@ -13,13 +13,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aerogramme";
-  version = "0.5.1";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "deuxfleurs-org";
     repo = "aerogramme";
     tag = finalAttrs.version;
-    hash = "sha256-YNCTrEH7/p//q8HmWJZ1smtWJVcisVmlC/Eh7AOlU2M=";
+    hash = "sha256-Ec3EaBnrdL1gU2oKSfNmJyRJwxv4AH74q+Qv/wZlaBc=";
   };
 
   # git.deuxfleurs.fr is not letting shallow clones of commits and getting timedout
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "https://git.deuxfleurs.fr/Deuxfleurs/garage.git" "https://github.com/deuxfleurs-org/garage.git"
   '';
 
-  cargoHash = "sha256-6saVYAUoIs1gI2JCXLUZjEQru4o+D4TzD3SY/Tnaf2c=";
+  cargoHash = "sha256-oJS/OCDcjW9eLprr43uQByNv/p8z3Dh+D2ItgazP74g=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
