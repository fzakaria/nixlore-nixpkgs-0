From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-codspeed: 5.0.3 -> 6.1.0
Date: Mon, 26 Oct 2026 09:39:19 +0000
Message-ID: <579157.patch.d6eb2d6c3427@nixpkgs.nixlore.dev>
In-Reply-To: <579157@nixpkgs.nixlore.dev>
References: <579157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579157/commits/d6eb2d6c3427fdf10cdcd87d9545904fd3ac7ade
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-codspeed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-codspeed/package.nix b/pkgs/by-name/ca/cargo-codspeed/package.nix
index 2ed1be99f5af..ced9b54f6ed7 100644
--- a/pkgs/by-name/ca/cargo-codspeed/package.nix
+++ b/pkgs/by-name/ca/cargo-codspeed/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-codspeed";
-  version = "5.0.3";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "CodSpeedHQ";
     repo = "codspeed-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M2dqibNz7tiiEu2ioiOIyOgNfoS8xlZy11vqUU2pKRU=";
+    hash = "sha256-usvpvrmz/+kKov9o48yuUQKg1V0T5t1BSYU3kJpWvaI=";
   };
 
-  cargoHash = "sha256-NLu5je+8JDEy+jMg8FotuQu6THVH49Sb1Xd4488FmAo=";
+  cargoHash = "sha256-+3tc9E3BsuilejBSpOmcTiXKfNfRNwafNxnhpO0VLiI=";
 
   nativeBuildInputs = [
     curl
