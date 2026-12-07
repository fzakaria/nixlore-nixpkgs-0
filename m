From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lockbook-desktop: 26.11.26 -> 26.12.2
Date: Mon, 07 Dec 2026 04:19:13 +0000
Message-ID: <598594.patch.13aec1de1198@nixpkgs.nixlore.dev>
In-Reply-To: <598594@nixpkgs.nixlore.dev>
References: <598594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598594/commits/13aec1de11980352910d66190e9ae4b929a4fc53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lockbook-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lockbook-desktop/package.nix b/pkgs/by-name/lo/lockbook-desktop/package.nix
index 6dc5eeec2df9..30fbb7ca1895 100644
--- a/pkgs/by-name/lo/lockbook-desktop/package.nix
+++ b/pkgs/by-name/lo/lockbook-desktop/package.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lockbook-desktop";
-  version = "26.11.26";
+  version = "26.12.2";
 
   src = fetchFromGitHub {
     owner = "lockbook";
     repo = "lockbook";
     tag = finalAttrs.version;
-    hash = "sha256-eo0TjFGoW+4894qEwWaT3wYHt+nn8+vk6TUaDwpxOHw=";
+    hash = "sha256-uIY5Gt/N7WW0OLbFShfetMyg+8fd46G41JkhtYFmOZ8=";
   };
 
-  cargoHash = "sha256-lJRtyUhCM+Q1FN0MeB/vAcoiba75vjlT+DutzvHq15w=";
+  cargoHash = "sha256-hXFb4WqJRYReKQ5YeIO9Fp+b4dEq05ayugqqDMla46Q=";
 
   nativeBuildInputs = [
     pkg-config
