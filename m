From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-login: 0-unstable-2026-03-13 -> 0-unstable-2026-04-01
Date: Wed, 01 Apr 2026 19:28:05 +0000
Message-ID: <505778.patch.0cb3061038e2@nixpkgs.nixlore.dev>
In-Reply-To: <505778@nixpkgs.nixlore.dev>
References: <505778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505778/commits/0cb3061038e2c0cca533e717eead5f61cec7c630
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-login/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-login/package.nix b/pkgs/by-name/uu/uutils-login/package.nix
index ccba1aa8f6cd..38165e913d12 100644
--- a/pkgs/by-name/uu/uutils-login/package.nix
+++ b/pkgs/by-name/uu/uutils-login/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-login";
-  version = "0-unstable-2026-03-13";
+  version = "0-unstable-2026-04-01";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "login";
-    rev = "48edf37818d005a49fd3b90fd29aeb21a4bcc5da";
-    hash = "sha256-cBpKoXgcEZcQWqOK2+yZnlWCWTTYK4z6PKgi4MDeOQk=";
+    rev = "c1a70e6c2f8125076c69a7eed7b0c267731ef00e";
+    hash = "sha256-eW8edhGeE3XnPq59kl2tz78QEu8SBsUKGbjU8vYEOSs=";
   };
 
-  cargoHash = "sha256-bvLQ6C6VySK/X+46kehOm5NOcgZnfQK9iz9cYbyPPu8=";
+  cargoHash = "sha256-h1judrTw9/r3iHRU3ndnJvx4ksHNCNHh67XpRDV1QkA=";
 
   cargoBuildFlags = [ "--workspace" ];
 
