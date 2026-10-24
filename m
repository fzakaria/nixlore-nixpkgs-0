From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundcraft: 0.6.1 -> 0.12.1
Date: Sat, 24 Oct 2026 12:18:14 +0000
Message-ID: <578303.patch.3b7321621e65@nixpkgs.nixlore.dev>
In-Reply-To: <578303@nixpkgs.nixlore.dev>
References: <578303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578303/commits/3b7321621e65c2c5146a74dc66c27f677849bb21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soundcraft/package.nix b/pkgs/by-name/so/soundcraft/package.nix
index 5f6fcb93c4f5..63be1493512f 100644
--- a/pkgs/by-name/so/soundcraft/package.nix
+++ b/pkgs/by-name/so/soundcraft/package.nix
@@ -23,17 +23,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "soundcraft";
-  version = "0.6.1";
+  version = "0.12.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "soundcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VC9DzuzajyGr82cEKPpgc0rezU9lJdaGNKd+foazRU8=";
+    hash = "sha256-KiNJ/iVR8QHW6z6BBTS3n1TCGsFsWkY2N+OMyywjND0=";
   };
 
-  cargoHash = "sha256-qaY9GeH26onJoYfJC1bCBu3q3Xmc5JV2SsK8xSqbLzE=";
+  cargoHash = "sha256-JHI2cqHfGYMn9e8QmRDt16sKc5mdIbjo/ajSnGMGpLA=";
 
   nativeBuildInputs = [
     pkg-config
