From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surfpool: 1.7.0 -> 1.8.0
Date: Wed, 25 Nov 2026 22:57:58 +0000
Message-ID: <593328.patch.abf6c0e11f30@nixpkgs.nixlore.dev>
In-Reply-To: <593328@nixpkgs.nixlore.dev>
References: <593328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593328/commits/abf6c0e11f30272b2b7b84d4fa361b5df1dfeb9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surfpool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surfpool/package.nix b/pkgs/by-name/su/surfpool/package.nix
index 716385e52b18..e5fd7122443d 100644
--- a/pkgs/by-name/su/surfpool/package.nix
+++ b/pkgs/by-name/su/surfpool/package.nix
@@ -20,18 +20,18 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "surfpool-cli";
-  version = "1.7.0";
+  version = "1.8.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "solana-foundation";
     repo = "surfpool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ka4AJtFRK4REz3q1k0kQCRrx5sVIPFmcZVwr1grfzfM=";
+    hash = "sha256-yBdNqHWsRiXBDAZRidNuP5permUeF75CJQ3N2i3qyeM=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-f3wU8AJ9gwCbrYPV4Qp5Rf/wk+ZyYhsDZeOyJ81R1yw=";
+  cargoHash = "sha256-vWOq22CB/p+e9odT4keO7paMEDrJSOxZnZp3nF9kdYI=";
 
   env = {
     RUSTFLAGS = "-Aunused";
