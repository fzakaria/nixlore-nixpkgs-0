From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surfpool: 1.5.0 -> 1.7.0
Date: Mon, 02 Nov 2026 15:11:09 +0000
Message-ID: <582274.patch.88a947b5ff25@nixpkgs.nixlore.dev>
In-Reply-To: <582274@nixpkgs.nixlore.dev>
References: <582274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582274/commits/88a947b5ff2506be328105f1da8e2aa0405f0c02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surfpool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surfpool/package.nix b/pkgs/by-name/su/surfpool/package.nix
index 2a624b1ccfc4..9a2795270b80 100644
--- a/pkgs/by-name/su/surfpool/package.nix
+++ b/pkgs/by-name/su/surfpool/package.nix
@@ -18,18 +18,18 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "surfpool-cli";
-  version = "1.5.0";
+  version = "1.7.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "solana-foundation";
     repo = "surfpool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DszqgmMW+hQ3wKhh3ZMioX1sAca333WzRIikKJFuyXg=";
+    hash = "sha256-Ka4AJtFRK4REz3q1k0kQCRrx5sVIPFmcZVwr1grfzfM=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-eOgPoHQVQVm+aSLsxAokjMyAyZBia/j/Bxux69WfklI=";
+  cargoHash = "sha256-f3wU8AJ9gwCbrYPV4Qp5Rf/wk+ZyYhsDZeOyJ81R1yw=";
 
   env = {
     RUSTFLAGS = "-Aunused";
