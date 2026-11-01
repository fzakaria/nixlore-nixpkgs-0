From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espup: 0.18.0 -> 0.19.0
Date: Sun, 01 Nov 2026 15:31:52 +0000
Message-ID: <581807.patch.51b8ea43886d@nixpkgs.nixlore.dev>
In-Reply-To: <581807@nixpkgs.nixlore.dev>
References: <581807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581807/commits/51b8ea43886da490f07a2d08421eddafaad4776f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/espup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/espup/package.nix b/pkgs/by-name/es/espup/package.nix
index cccb3aa21313..8b46397689b8 100644
--- a/pkgs/by-name/es/espup/package.nix
+++ b/pkgs/by-name/es/espup/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "espup";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "esp-rs";
     repo = "espup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1u7gayph6PTvm3FE1XXIsTGzS5P/39h+mVxPlkN7IQs=";
+    hash = "sha256-mNpOaiAcNoVRiKtHcyYKS9RA0cYTR2ImOLauSAcgBHI=";
   };
 
-  cargoHash = "sha256-SlCdCio76Ahyh5HkGAUc10hkWzt3efhNpOIYfFJ/tEM=";
+  cargoHash = "sha256-Oicd+7lvXuYmTYt/QqswuEm7TQUCwtlD8yWllmi/ZoE=";
 
   nativeBuildInputs = [
     pkg-config
