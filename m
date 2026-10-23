From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hayabusa-sec: 4.1.0 -> 4.2.0
Date: Fri, 23 Oct 2026 03:46:08 +0000
Message-ID: <577650.patch.afc308070822@nixpkgs.nixlore.dev>
In-Reply-To: <577650@nixpkgs.nixlore.dev>
References: <577650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577650/commits/afc30807082253ec244fc3e81c4817020d83cbfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayabusa-sec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
index 0d83e1bf6810..2205aad56c50 100644
--- a/pkgs/by-name/ha/hayabusa-sec/package.nix
+++ b/pkgs/by-name/ha/hayabusa-sec/package.nix
@@ -11,18 +11,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hayabusa-sec";
-  version = "4.1.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "Yamato-Security";
     repo = "hayabusa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k4t0DY0EkSU8jTzUwkBynopLcI/ZxaShrLVg7x1pN+U=";
+    hash = "sha256-MaYD3Za0o1bb1SyGRsOLXny0jJfAO16y2VVg6MrjeQI=";
     # Include the hayabusa-rules
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-fADma0ssh5t6A1gKd5yyy6DTqjYUvqQNaHT+McKRShU=";
+  cargoHash = "sha256-br9gLdVSTL6MoCiRi/TiagzOkangTrCdyRkYrQxKvgw=";
 
   nativeBuildInputs = [
     makeWrapper
