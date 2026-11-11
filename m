From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-sort-derives: 0.14.1 -> 0.15.0
Date: Wed, 11 Nov 2026 03:10:52 +0000
Message-ID: <586537.patch.aca029fd5753@nixpkgs.nixlore.dev>
In-Reply-To: <586537@nixpkgs.nixlore.dev>
References: <586537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586537/commits/aca029fd57533770a42cfe9368c1fcb9f1b17e35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-sort-derives/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-sort-derives/package.nix b/pkgs/by-name/ca/cargo-sort-derives/package.nix
index 251e96bbb123..7264dd3d981b 100644
--- a/pkgs/by-name/ca/cargo-sort-derives/package.nix
+++ b/pkgs/by-name/ca/cargo-sort-derives/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-sort-derives";
-  version = "0.14.1";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "lusingander";
     repo = "cargo-sort-derives";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BFIsgoAierFgcwtXeeapZLZ/Ujc4xiEBf064qP+MKgc=";
+    hash = "sha256-YNZmEHjmedLXfKKqJjF24knly+S4Sehfgk8Wqlb/oa0=";
   };
 
-  cargoHash = "sha256-5w5en18/Yyd+ZwB3tLTPZdylSL95MyxvNC3doT2lDB0=";
+  cargoHash = "sha256-fj5kWJ6BV2WOYpJ3PEq2KGqAMzgHAuuGeK2hBl0mjFY=";
 
   meta = {
     description = "Cargo subcommand to sort derive attributes";
