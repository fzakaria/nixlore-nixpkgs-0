From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lockbook-desktop: 26.11.26 -> 26.12.2
Date: Mon, 07 Dec 2026 13:47:58 +0000
Message-ID: <598770.patch.83bf6624172c@nixpkgs.nixlore.dev>
In-Reply-To: <598770@nixpkgs.nixlore.dev>
References: <598770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598770/commits/83bf6624172c6f3450c8ed7cdbeb57eb8f7da5c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13aec1de11980352910d66190e9ae4b929a4fc53)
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
