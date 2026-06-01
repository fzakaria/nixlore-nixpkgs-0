From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-gnome-theme: 149.1 -> 150
Date: Mon, 01 Jun 2026 21:26:13 +0000
Message-ID: <526880.patch.499525fa3067@nixpkgs.nixlore.dev>
In-Reply-To: <526880@nixpkgs.nixlore.dev>
References: <526880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526880/commits/499525fa30674a6d10aca636cb03870895526117
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e537b593f6e25c2e1b705a4c0fdde31283e30e82)
---
 pkgs/by-name/fi/firefox-gnome-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firefox-gnome-theme/package.nix b/pkgs/by-name/fi/firefox-gnome-theme/package.nix
index 602933889502..8dfd36de3e72 100644
--- a/pkgs/by-name/fi/firefox-gnome-theme/package.nix
+++ b/pkgs/by-name/fi/firefox-gnome-theme/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "firefox-gnome-theme";
-  version = "149.1";
+  version = "150";
 
   src = fetchFromGitHub {
     owner = "rafaelmardojai";
     repo = "firefox-gnome-theme";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QFY6Eu0kmaWl8W76bXs5K2BVtTh+Md+1rGba1WiTYxU=";
+    hash = "sha256-UdfMivNMwCCqQsYDg5pSz8X2IOaOrIZLIIy+Bg3CO2o=";
   };
 
   dontConfigure = true;
