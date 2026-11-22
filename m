From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-vet: 0.10.3 -> 0.10.4
Date: Sun, 22 Nov 2026 11:32:17 +0000
Message-ID: <591712.patch.da43e59f1724@nixpkgs.nixlore.dev>
In-Reply-To: <591712@nixpkgs.nixlore.dev>
References: <591712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591712/commits/da43e59f172451d23da8c19735098962130d6e97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-vet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-vet/package.nix b/pkgs/by-name/ca/cargo-vet/package.nix
index 3ba733d163d5..596ee0144e96 100644
--- a/pkgs/by-name/ca/cargo-vet/package.nix
+++ b/pkgs/by-name/ca/cargo-vet/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-vet";
-  version = "0.10.3";
+  version = "0.10.4";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "cargo-vet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/c5Eo21vNrG0Mu2vZCpSUWuJ/Mf+WbvW1NzG+y0xnGU=";
+    hash = "sha256-pib5HI2rdMFZOo8+QvCZTxBAcgjZh4MoBAmc0AsBfFg=";
   };
 
-  cargoHash = "sha256-NAgoq1XKCyu54w6Oh4nzj/DsinaMbe16jxdbns2UqlY=";
+  cargoHash = "sha256-epJWvKJ6Ks3eBfL+Ve9XydrJN+ses8J3OO2jld2PBag=";
 
   # the test_project tests require internet access
   checkFlags = [ "--skip=test_project" ];
