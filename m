From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] vaultwarden: 1.34.2 -> 1.34.3
Date: Thu, 30 Oct 2025 21:04:07 +0000
Message-ID: <457093.patch.fce422d5a747@nixpkgs.nixlore.dev>
In-Reply-To: <457093@nixpkgs.nixlore.dev>
References: <457093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457093/commits/fce422d5a7477b40f983cfcca65c204a14529d68
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dani-garcia/vaultwarden/releases/tag/1.34.3
(cherry picked from commit 55cf9530c0db4e09a28bd6d92ce85a2bb9b02a97)
---
 pkgs/by-name/va/vaultwarden/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vaultwarden/package.nix b/pkgs/by-name/va/vaultwarden/package.nix
index 7f6e244dc1d2..2d096be95aa8 100644
--- a/pkgs/by-name/va/vaultwarden/package.nix
+++ b/pkgs/by-name/va/vaultwarden/package.nix
@@ -19,16 +19,16 @@ in
 
 rustPlatform.buildRustPackage rec {
   pname = "vaultwarden";
-  version = "1.34.2";
+  version = "1.34.3";
 
   src = fetchFromGitHub {
     owner = "dani-garcia";
     repo = "vaultwarden";
     rev = version;
-    hash = "sha256-hY1kAVkoNFwFrUUZGhPApTKuIPz07K337fDWOmbnWik=";
+    hash = "sha256-Dj0ySVRvBZ/57+UHas3VI8bi/0JBRqn0IW1Dq+405J0=";
   };
 
-  cargoHash = "sha256-SDwpatqTzbM6vbuH7u7F5Xvg2p+XFV9m02jKKMEoEr8=";
+  cargoHash = "sha256-4sDagd2XGamBz1XvDj4ycRVJ0F+4iwHOPlj/RglNDqE=";
 
   # used for "Server Installed" version in admin panel
   env.VW_VERSION = version;
