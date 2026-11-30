From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icm: 0.11.5 -> 0.11.6
Date: Mon, 30 Nov 2026 04:00:14 +0000
Message-ID: <595361.patch.79c94d0d269d@nixpkgs.nixlore.dev>
In-Reply-To: <595361@nixpkgs.nixlore.dev>
References: <595361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595361/commits/79c94d0d269d91a688acb92afd437dd8d4a8214f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ic/icm/package.nix b/pkgs/by-name/ic/icm/package.nix
index 46928e98fc39..7cc08de486eb 100644
--- a/pkgs/by-name/ic/icm/package.nix
+++ b/pkgs/by-name/ic/icm/package.nix
@@ -15,17 +15,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "icm";
-  version = "0.11.5";
+  version = "0.11.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rtk-ai";
     repo = "icm";
     tag = "icm-v${finalAttrs.version}";
-    hash = "sha256-u8EQraSq3U3jL3W2LEJwpucXphoPSSgJBGnhAu+HZJU=";
+    hash = "sha256-Kzl5RyXhYuKKjt/LqtLV0VRZLFXRxx0APEtkr9qIaOw=";
   };
 
-  cargoHash = "sha256-Vu/I7z/sD0nE6qjyKFsUz9swa8N4w+TY6dtU342pnQQ=";
+  cargoHash = "sha256-AEQNwW/TnFREKYXZeklPGsOkukgrBX6xVsCYVuB3vtQ=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
