From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bign-handheld-thumbnailer: 1.2.1 -> 2.0.0
Date: Fri, 04 Dec 2026 05:09:43 +0000
Message-ID: <597340.patch.54f60de112e4@nixpkgs.nixlore.dev>
In-Reply-To: <597340@nixpkgs.nixlore.dev>
References: <597340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597340/commits/54f60de112e4c7189dc5fc38dad8cb5053e5287b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix b/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix
index 7a556a3a73f8..c4052f09813c 100644
--- a/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix
+++ b/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix
@@ -16,18 +16,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bign-handheld-thumbnailer";
-  version = "1.2.1";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "MateusRodCosta";
     repo = "bign-handheld-thumbnailer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RlqwAd1L5r3IQEQe1jY4oFKy615w5N1nB74V6DFTbxw=";
+    hash = "sha256-dt4DBGpwGcpfOl6X1BrUhe+mQ/XKICNoIXuvlM9yWuc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-VPsmZeZfWOTt2O2E0h7UA4rVRCt4nCD8+7N0G2UrxgI=";
+    hash = "sha256-w4JUXxSb6EGEUy/N7r6ae4l7uYEnKfJnNQFXQcIJUe4=";
   };
 
   strictDeps = true;
