From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpd-pocket-4-pipewire: 0.0.1 -> 0.0.3
Date: Wed, 25 Nov 2026 12:41:38 +0000
Message-ID: <593038.patch.68194f2c7365@nixpkgs.nixlore.dev>
In-Reply-To: <593038@nixpkgs.nixlore.dev>
References: <593038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593038/commits/68194f2c7365294df7ff60ba776e66547c6b1b18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpd-pocket-4-pipewire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpd-pocket-4-pipewire/package.nix b/pkgs/by-name/gp/gpd-pocket-4-pipewire/package.nix
index 8a160b24ab34..d8dc9397b23d 100644
--- a/pkgs/by-name/gp/gpd-pocket-4-pipewire/package.nix
+++ b/pkgs/by-name/gp/gpd-pocket-4-pipewire/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpd-pocket-4-pipewire";
-  version = "0.0.1";
+  version = "0.0.3";
 
   src = fetchFromGitHub {
     owner = "Manawyrm";
     repo = "gpd-pocket-4-pipewire";
     tag = finalAttrs.version;
-    hash = "sha256-FNnEfY1a3CeFCH+dRwb7NyOeDPeHDnwacw/8jLawDK0=";
+    hash = "sha256-5jLOSknAubZXadaf7IPFVXRLfsLrYrB6vgAtjhy0PE8=";
   };
 
   postPatch = ''
