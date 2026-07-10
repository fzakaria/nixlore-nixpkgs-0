From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-psp: 0.2.8 -> 0.2.9
Date: Fri, 10 Jul 2026 21:23:20 +0000
Message-ID: <540512.patch.9d5e52602746@nixpkgs.nixlore.dev>
In-Reply-To: <540512@nixpkgs.nixlore.dev>
References: <540512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540512/commits/9d5e5260274646472a5738cd4cffc836b91ecfd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-psp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-psp/package.nix b/pkgs/by-name/ca/cargo-psp/package.nix
index 03957e7599a3..151bf0c4aee1 100644
--- a/pkgs/by-name/ca/cargo-psp/package.nix
+++ b/pkgs/by-name/ca/cargo-psp/package.nix
@@ -7,14 +7,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-psp";
-  version = "0.2.8";
+  version = "0.2.9";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Jud89nYJq4xZn2HudmSA82hOYwItrrTblhIfeqqIqm8=";
+    hash = "sha256-zifaXT7Yzo1tG11PrwIIopOul83jBR2Nbdb02l6M0rk=";
   };
 
-  cargoHash = "sha256-oL2KbhpqvPhtN7hpAuR6a383pPKlW1XuXkoew0ZvPUo=";
+  cargoHash = "sha256-M7dBm5a+xAVORvX6sSTZ5JBSNsImi5OTXr+JPFq0DtU=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
