From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bichon: 2.2.0 -> 2.4.0
Date: Thu, 12 Nov 2026 03:56:31 +0000
Message-ID: <587012.patch.8ae7a6480ea3@nixpkgs.nixlore.dev>
In-Reply-To: <587012@nixpkgs.nixlore.dev>
References: <587012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587012/commits/8ae7a6480ea38ab019616fb2fa2766435f0d3539
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bichon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bichon/package.nix b/pkgs/by-name/bi/bichon/package.nix
index 4c9220785871..140a0a26535c 100644
--- a/pkgs/by-name/bi/bichon/package.nix
+++ b/pkgs/by-name/bi/bichon/package.nix
@@ -18,17 +18,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bichon";
-  version = "2.2.0";
+  version = "2.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustmailer";
     repo = "bichon";
     tag = finalAttrs.version;
-    hash = "sha256-NwEv7BUmBviK6ZjLWhUcaldQxQHLsJm7URNOkzbrTUE=";
+    hash = "sha256-evgj4HbiD2Ljh1DXS9hZjyW/81dQmFRAK9L53A80pk8=";
   };
 
-  cargoHash = "sha256-cGRPZd3V+6T/JWWm0giV19EvXuoPZBNUtf37xCud7Ow=";
+  cargoHash = "sha256-dZdjaAh+0ZDGtcH0jU7P+jtTgivFW7R4d4IOIoJC7Co=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
