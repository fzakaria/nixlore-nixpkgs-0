From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edhm-ui: 3.0.72 -> 3.0.74
Date: Wed, 21 Oct 2026 01:37:26 +0000
Message-ID: <576629.patch.f3061f6ab363@nixpkgs.nixlore.dev>
In-Reply-To: <576629@nixpkgs.nixlore.dev>
References: <576629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576629/commits/f3061f6ab363c64fd5eb868ff46dbc6116d83acd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edhm-ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
index 2d3129b86935..548c26b7c715 100644
--- a/pkgs/by-name/ed/edhm-ui/package.nix
+++ b/pkgs/by-name/ed/edhm-ui/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edhm-ui";
-  version = "3.0.72";
+  version = "3.0.74";
 
   strictDeps = true;
 
   src = fetchzip {
     url = "https://github.com/BlueMystical/EDHM_UI/releases/download/v${finalAttrs.version}/edhm-ui-v3-linux-x64.zip";
-    hash = "sha256-bpYNl/I2T3sNbhjqqbYXo7c8JWi9tUBBDX/aRSIz+rA=";
+    hash = "sha256-U9CJq4+e7f0ngTQTsUEeGds0gw34s6s9geIo7PV0wmQ=";
   };
 
   nativeBuildInputs = [
