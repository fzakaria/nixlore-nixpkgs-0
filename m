From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio_rs: 0.7.0 -> 0.10.0
Date: Tue, 03 Nov 2026 09:02:23 +0000
Message-ID: <582596.patch.512fc729904d@nixpkgs.nixlore.dev>
In-Reply-To: <582596@nixpkgs.nixlore.dev>
References: <582596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582596/commits/512fc729904d1b20d44e08fe54b8ad920e5043d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portfolio_rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/portfolio_rs/package.nix b/pkgs/by-name/po/portfolio_rs/package.nix
index 35dfe4e2d186..0c747f0a1ca7 100644
--- a/pkgs/by-name/po/portfolio_rs/package.nix
+++ b/pkgs/by-name/po/portfolio_rs/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "portfolio_rs";
-  version = "0.7.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "MarkusZoppelt";
     repo = "portfolio_rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SuukTNEfPOCCE5bg08/K7M68R2dAe75cch39whtcSWg=";
+    hash = "sha256-C90Y9qbiFccJRcuc83dVJiehafZj1EQaUi7JAOscpYQ=";
   };
 
-  cargoHash = "sha256-L14Cu/Gex6FGeSEL7zcY+E6khtkH6fwzqkjHm67ALUw=";
+  cargoHash = "sha256-kypFlb+HclafS0ZATzDifbvPOEUMVCieEnKMgGfmlZk=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
