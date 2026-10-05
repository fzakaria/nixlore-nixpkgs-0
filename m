From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-psp: 0.2.9 -> 0.2.10
Date: Mon, 05 Oct 2026 12:58:09 +0000
Message-ID: <570507.patch.a80df278074f@nixpkgs.nixlore.dev>
In-Reply-To: <570507@nixpkgs.nixlore.dev>
References: <570507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570507/commits/a80df278074f55b62a62af0d2233618779a3eae6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-psp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-psp/package.nix b/pkgs/by-name/ca/cargo-psp/package.nix
index 151bf0c4aee1..fa97f446f9d3 100644
--- a/pkgs/by-name/ca/cargo-psp/package.nix
+++ b/pkgs/by-name/ca/cargo-psp/package.nix
@@ -7,14 +7,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-psp";
-  version = "0.2.9";
+  version = "0.2.10";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-zifaXT7Yzo1tG11PrwIIopOul83jBR2Nbdb02l6M0rk=";
+    hash = "sha256-vc3SAFxEUU7nq+DWFnnjFKSAXSUxIuQ3vp/rhU2qChU=";
   };
 
-  cargoHash = "sha256-M7dBm5a+xAVORvX6sSTZ5JBSNsImi5OTXr+JPFq0DtU=";
+  cargoHash = "sha256-h1bb7i4B28sFvomyLk51Jl7sAe6obgG6i2HbSM5ERP4=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
