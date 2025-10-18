From: "Markus Zoppelt" <markus@zoppelt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio_rs: 0.6.0 -> 0.6.1
Date: Sat, 18 Oct 2025 15:04:54 +0000
Message-ID: <453247.patch.67b35c4275cb@nixpkgs.nixlore.dev>
In-Reply-To: <453247@nixpkgs.nixlore.dev>
References: <453247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453247/commits/67b35c4275cb3c91964b9886a9d00cca081cd336
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portfolio_rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/portfolio_rs/package.nix b/pkgs/by-name/po/portfolio_rs/package.nix
index c322f0d49b21..40dcef68800c 100644
--- a/pkgs/by-name/po/portfolio_rs/package.nix
+++ b/pkgs/by-name/po/portfolio_rs/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "portfolio_rs";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "MarkusZoppelt";
     repo = "portfolio_rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WCz41eJciYwvljiyg5MESiz4eUXBpot7+j81PPyG+fY=";
+    hash = "sha256-9EMhDbco+NmYRPuPFox05FO2JIVNFdWjwix0/gBusNA=";
   };
 
-  cargoHash = "sha256-s+/IaajmdKu49nQ49RdjudgKW9KdAix0Ryj+N+wnuZU=";
+  cargoHash = "sha256-sfq1wiysNCkUVCMus4J/hekiv31MzbYQRUom2YOH+1Y=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
