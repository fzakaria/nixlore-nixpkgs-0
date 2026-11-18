From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rayburst: 4.1.1 -> 4.1.2
Date: Wed, 18 Nov 2026 18:57:59 +0000
Message-ID: <590026.patch.9ffcc248839b@nixpkgs.nixlore.dev>
In-Reply-To: <590026@nixpkgs.nixlore.dev>
References: <590026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590026/commits/9ffcc248839bd80b1eb81ced2cf808c40bf7a8a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rayburst/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/rayburst/package.nix b/pkgs/by-name/ra/rayburst/package.nix
index a45e8e07de25..717397a74e0a 100644
--- a/pkgs/by-name/ra/rayburst/package.nix
+++ b/pkgs/by-name/ra/rayburst/package.nix
@@ -28,16 +28,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rayburst";
-  version = "4.1.1";
+  version = "4.1.2";
 
   src = fetchFromGitHub {
     owner = "AnInsomniacy";
     repo = "rayburst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dQGkY681vsPzeKK6a1bUY89Me6WLQqPs6vdlOrl9TMk=";
+    hash = "sha256-bU1MQZM4oxt1iwUs/XwjeMjNNMm3VUKQyeVtMLFrZzo=";
   };
 
-  cargoHash = "sha256-2OwbO27u4faulirN6k/mzyoVhhTG3xZ8lbHjBLSXtpE=";
+  cargoHash = "sha256-BeQV6B3ESNLjj3ZNnSl1UCHTly0zI6d2gJnwVRGsFpY=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       src
       ;
     inherit pnpm;
-    hash = "sha256-uSS4R3X8SsWoyJn87rcJ1dhDdG0r0Sebn3Q+95RabCE=";
+    hash = "sha256-S7xM5GLxQahOk1Mpter2kCkSxyntfN1tEexGJSRjhLE=";
     fetcherVersion = 4;
   };
 
