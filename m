From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-sort-derives: 0.15.0 -> 0.16.0
Date: Fri, 04 Dec 2026 04:49:59 +0000
Message-ID: <597333.patch.0836d9bc7613@nixpkgs.nixlore.dev>
In-Reply-To: <597333@nixpkgs.nixlore.dev>
References: <597333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597333/commits/0836d9bc7613e731c6e66509b41bdbb259338db9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-sort-derives/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-sort-derives/package.nix b/pkgs/by-name/ca/cargo-sort-derives/package.nix
index 7264dd3d981b..9d4c24ff06ed 100644
--- a/pkgs/by-name/ca/cargo-sort-derives/package.nix
+++ b/pkgs/by-name/ca/cargo-sort-derives/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-sort-derives";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "lusingander";
     repo = "cargo-sort-derives";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YNZmEHjmedLXfKKqJjF24knly+S4Sehfgk8Wqlb/oa0=";
+    hash = "sha256-nZF9zkXys8FJbp+n8peRKr2LACCmMIl5V8PQa97x5NU=";
   };
 
-  cargoHash = "sha256-fj5kWJ6BV2WOYpJ3PEq2KGqAMzgHAuuGeK2hBl0mjFY=";
+  cargoHash = "sha256-9edmeNul8QFEMCeT8haz45E0wtknRqTIqxARwn3ZboE=";
 
   meta = {
     description = "Cargo subcommand to sort derive attributes";
