From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyncy: 2.1.0 -> 2.2.0
Date: Thu, 06 Nov 2025 02:17:55 +0000
Message-ID: <459007.patch.29427a5c5ca1@nixpkgs.nixlore.dev>
In-Reply-To: <459007@nixpkgs.nixlore.dev>
References: <459007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459007/commits/29427a5c5ca1666d7d4f01f2c12ade6e07cb6b6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsyncy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsyncy/package.nix b/pkgs/by-name/rs/rsyncy/package.nix
index 131d894de0f5..a4e7f6807591 100644
--- a/pkgs/by-name/rs/rsyncy/package.nix
+++ b/pkgs/by-name/rs/rsyncy/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "rsyncy";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "laktak";
     repo = "rsyncy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sy0aMYT7xrBfXB3YxLGL49jKVnRpWo5k+3mjQNAOagU=";
+    hash = "sha256-ZWahPfAW6m86C0jdUB8Hfmx2A3i4NLsnAWI0HVoAbcE=";
   };
 
-  vendorHash = "sha256-vexWkbUQdkWrDJVvu2T4z4hbiCANuW0qLNFNSiTmYtY=";
+  vendorHash = "sha256-xEjLMp4hbRrSvHBsuFxYsyNB7s2P876dV1NyAXycGoo=";
 
   ldflags = [
     "-s"
