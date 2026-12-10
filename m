From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacetimedb: 2.17.0 -> 2.18.0
Date: Thu, 10 Dec 2026 16:47:34 +0000
Message-ID: <600416.patch.f8d654f49879@nixpkgs.nixlore.dev>
In-Reply-To: <600416@nixpkgs.nixlore.dev>
References: <600416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600416/commits/f8d654f498796a1a5040f987bb64e8a54edd48c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210164734.lny97mUBA6Dfp_7tb-GVkri7x2WxvQvy5q7xBDqzJbY@z>

---
 pkgs/by-name/sp/spacetimedb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index 42dbf9362b80..9f2df81c5a55 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -19,20 +19,20 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
-  version = "2.17.0";
+  version = "2.18.0";
 
   src = fetchFromGitHub {
     owner = "clockworklabs";
     repo = "spacetimedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4kX7XAH9HQJLCig0XdiPg6lCPBMsvA4dOwSjOuWW6XA=";
+    hash = "sha256-cSyozSA9G0gxccxlxyZHn8UqsUsPdKcn7GVWBXosJWY=";
   };
 
   cargoPatches = [
     ./update-git2.patch
   ];
 
-  cargoHash = "sha256-meG584VYLvoVYdHdTqg1sP/jYOiXtylmC4koCjuc0i8=";
+  cargoHash = "sha256-OdJM47Eo09MN06ZLEVwzgmTXoT6p6n89i3T/kEebRtw=";
 
   postPatch = ''
     substituteInPlace crates/cli/src/schema_extract/tests.rs \
