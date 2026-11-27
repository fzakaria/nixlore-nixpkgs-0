From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-pack: enable structuredAttrs
Date: Fri, 27 Nov 2026 23:06:06 +0000
Message-ID: <594374.patch.ed9a8a4c60e1@nixpkgs.nixlore.dev>
In-Reply-To: <594374@nixpkgs.nixlore.dev>
References: <594374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594374/commits/ed9a8a4c60e1c4f227efb2423c9af83be6bfa5ec
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasm-pack/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wasm-pack/package.nix b/pkgs/by-name/wa/wasm-pack/package.nix
index fb3c59e1596f..428f6374b0e9 100644
--- a/pkgs/by-name/wa/wasm-pack/package.nix
+++ b/pkgs/by-name/wa/wasm-pack/package.nix
@@ -11,6 +11,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasm-pack";
   version = "0.15.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "wasm-bindgen";
     repo = "wasm-pack";
