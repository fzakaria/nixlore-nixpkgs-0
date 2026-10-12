From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundcraft: 0.5.0 -> 0.6.1
Date: Mon, 12 Oct 2026 19:10:06 +0000
Message-ID: <573319.patch.0151e4956cfd@nixpkgs.nixlore.dev>
In-Reply-To: <573319@nixpkgs.nixlore.dev>
References: <573319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573319/commits/0151e4956cfdb908d242504ccc0bdbda528fee7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soundcraft/package.nix b/pkgs/by-name/so/soundcraft/package.nix
index cba6f671aaeb..5f6fcb93c4f5 100644
--- a/pkgs/by-name/so/soundcraft/package.nix
+++ b/pkgs/by-name/so/soundcraft/package.nix
@@ -23,17 +23,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "soundcraft";
-  version = "0.5.0";
+  version = "0.6.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "soundcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rOFqnKmhbokRZQObNGBQOeqeXT6sZwO623G/7oUPJGk=";
+    hash = "sha256-VC9DzuzajyGr82cEKPpgc0rezU9lJdaGNKd+foazRU8=";
   };
 
-  cargoHash = "sha256-4zY/R2IJ8lpSrEx6+7cEtdsrjgPhyzwngbMoRk5yErk=";
+  cargoHash = "sha256-qaY9GeH26onJoYfJC1bCBu3q3Xmc5JV2SsK8xSqbLzE=";
 
   nativeBuildInputs = [
     pkg-config
