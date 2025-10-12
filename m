From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worker-build: re-enable Rust checks
Date: Sun, 12 Oct 2025 14:28:10 +0000
Message-ID: <451359.patch.b5d76676eb58@nixpkgs.nixlore.dev>
In-Reply-To: <451359@nixpkgs.nixlore.dev>
References: <451359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451359/commits/b5d76676eb58544280c67210ca70ed75a09e4bfd
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/worker-build/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/wo/worker-build/package.nix b/pkgs/by-name/wo/worker-build/package.nix
index e4ddce998e36..34bcbff3076d 100644
--- a/pkgs/by-name/wo/worker-build/package.nix
+++ b/pkgs/by-name/wo/worker-build/package.nix
@@ -20,9 +20,6 @@ rustPlatform.buildRustPackage rec {
 
   buildAndTestSubdir = "worker-build";
 
-  # missing some module upstream to run the tests
-  doCheck = false;
-
   meta = {
     description = "Tool to be used as a custom build command for a Cloudflare Workers `workers-rs` project";
     mainProgram = "worker-build";
