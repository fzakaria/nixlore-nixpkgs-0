From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaytreesave: 0.4.0 -> 0.4.2
Date: Sun, 05 Jul 2026 13:08:58 +0000
Message-ID: <538665.patch.d31ee815bc60@nixpkgs.nixlore.dev>
In-Reply-To: <538665@nixpkgs.nixlore.dev>
References: <538665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538665/commits/d31ee815bc60beb7e33ad7326fee9ab54ddc1156
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaytreesave/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swaytreesave/package.nix b/pkgs/by-name/sw/swaytreesave/package.nix
index 2ff1ad652253..802e8e3773e4 100644
--- a/pkgs/by-name/sw/swaytreesave/package.nix
+++ b/pkgs/by-name/sw/swaytreesave/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "swaytreesave";
-  version = "0.4.0";
+  version = "0.4.2";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "fabienjuif";
     repo = "swaytreesave";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aAJBbauOiFERABF13hMhxyvRBzcx5c1F+vbm/U+JS8o=";
+    hash = "sha256-CEhtO7gjuuQ58kWsQKJTDqSqqw2lF7EUsO/i8d0NIiU=";
   };
 
-  cargoHash = "sha256-5nI7YJyCu7kZTa+Gsp0LCQXNjwVhUqOAxLC7XGtfKVk=";
+  cargoHash = "sha256-gbcVgdGvKxQioL6aQcMoajsJo2rTPDNqEhsywFPCQ0s=";
 
   meta = {
     description = "CLI to save and load your compositors tree/layout";
