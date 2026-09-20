From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tokstat: 0.7.0 -> 0.8.0
Date: Sun, 20 Sep 2026 08:44:05 +0000
Message-ID: <565170.patch.24a9123c9e4c@nixpkgs.nixlore.dev>
In-Reply-To: <565170@nixpkgs.nixlore.dev>
References: <565170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565170/commits/24a9123c9e4c2b7604837f773d1bf3a5d3f05bac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tokstat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tokstat/package.nix b/pkgs/by-name/to/tokstat/package.nix
index a0639ea7256d..462ea8c1886e 100644
--- a/pkgs/by-name/to/tokstat/package.nix
+++ b/pkgs/by-name/to/tokstat/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tokstat";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "pbek";
     repo = "tokstat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JXjQiPhkkSJh4oWVqTq3lJdVYaknPDCnZ7L+K1vVb/4=";
+    hash = "sha256-63NImonaCaRefJ2dSlHq1iG/w9qW38s0OHFkWqgxn/c=";
   };
 
-  cargoHash = "sha256-WtKyq09GRQvPvvw1bfGYCKxQpW6MRR2DOWJ/tC+QJuA=";
+  cargoHash = "sha256-lOxIPAnYZl8TakfJXrui+Rck8FF7cI1BPU95cyFwfj4=";
 
   nativeBuildInputs = [
     pkg-config
