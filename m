From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aver: 0.30.0 -> 0.33.0
Date: Sat, 07 Nov 2026 22:35:07 +0000
Message-ID: <584724.patch.8b861dfecaa2@nixpkgs.nixlore.dev>
In-Reply-To: <584724@nixpkgs.nixlore.dev>
References: <584724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584724/commits/8b861dfecaa2dbcee620454d6b0d16bb364a7ef3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/aver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/aver/package.nix b/pkgs/by-name/av/aver/package.nix
index 4576ddd705d2..ae24d4ece892 100644
--- a/pkgs/by-name/av/aver/package.nix
+++ b/pkgs/by-name/av/aver/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aver";
-  version = "0.30.0";
+  version = "0.33.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasisz";
     repo = "aver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ncAPlJue+GGhfSB16jjTpC3V+b8Xc+9d4ITOCqywRf4=";
+    hash = "sha256-y9fXnXdlDD8NqcGcbI72CYMaofOHurBNWz8E+VoqewQ=";
   };
 
-  cargoHash = "sha256-J/X2X0HES4oZkYUKmsHFby/HhS3qXWptmbMqmExychs=";
+  cargoHash = "sha256-ilWcJJEqjcN/ALtm8xx58+rkXVyKg1NJKJWjJZ08/D4=";
 
   cargoBuildFlags = [
     "--workspace"
