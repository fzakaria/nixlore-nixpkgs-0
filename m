From: "Matthijs Brobbel" <m1brobbel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi: 0.63.2 -> 0.65.0
Date: Fri, 27 Feb 2026 16:07:16 +0000
Message-ID: <494853.patch.8a780ebc4208@nixpkgs.nixlore.dev>
In-Reply-To: <494853@nixpkgs.nixlore.dev>
References: <494853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494853/commits/8a780ebc4208465e5478538d21a6450bb3467286
X-GitHub-Login: mbrobbel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index fe6c9206ebbf..d3dd7c671495 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pixi";
-  version = "0.63.2";
+  version = "0.65.0";
 
   src = fetchFromGitHub {
     owner = "prefix-dev";
     repo = "pixi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XI7NyZhqPAgQlagCsW0GulQaHxRfgI0X/wOM19phnSA=";
+    hash = "sha256-/0h3k9Ggyxn4+1rryMrEvPi5KDEbRE30Xj0z11u4Jvo=";
   };
 
-  cargoHash = "sha256-Tx3XHz7/t27WB2N2QqlLzpfilRD2+dwNvC54NF0kwz8=";
+  cargoHash = "sha256-wno+dAX3ibIVPr7gSPybSM2fNreILkFXhdgQvjvMYl4=";
 
   nativeBuildInputs = [
     pkg-config
