From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer-unwrapped: 2026-10-26 -> 2026-11-02
Date: Thu, 05 Nov 2026 14:04:28 +0000
Message-ID: <583625.patch.55c540f44dc3@nixpkgs.nixlore.dev>
In-Reply-To: <583625@nixpkgs.nixlore.dev>
References: <583625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583625/commits/55c540f44dc3bc693b2a1b27e2a151ac17624bc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
index 2b631a22cb26..0c3d4e14d332 100644
--- a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
@@ -15,15 +15,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-analyzer-unwrapped";
-  version = "2026-10-26";
+  version = "2026-11-02";
 
-  cargoHash = "sha256-pvUF1JqpENYc/p5CHoTZ8RKhIBEQnebmbwd5H2s8oYk=";
+  cargoHash = "sha256-8R9l8vzV99dQzfLIyVvbLBdGTET1E2nNEFGk/OJr6Ig=";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rust-analyzer";
     rev = finalAttrs.version;
-    hash = "sha256-3/DMV3Lpmthk6OV2b7bJSJ5Okouyvl755YZENyLwllo=";
+    hash = "sha256-Mbvkf7AkcYAkr3QkZvbHJAeWDzhdXLb3p++tDJIXsC8=";
   };
 
   cargoBuildFlags = [
