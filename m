From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcrd: 2.1.5 -> 2.1.7
Date: Tue, 18 Aug 2026 19:42:58 +0000
Message-ID: <554035.patch.37359fd91ca0@nixpkgs.nixlore.dev>
In-Reply-To: <554035@nixpkgs.nixlore.dev>
References: <554035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554035/commits/37359fd91ca0556c0df27fd9e5a2f1018c3cea22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcrd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dc/dcrd/package.nix b/pkgs/by-name/dc/dcrd/package.nix
index 1f349723c597..a5a658a8d2e4 100644
--- a/pkgs/by-name/dc/dcrd/package.nix
+++ b/pkgs/by-name/dc/dcrd/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dcrd";
-  version = "2.1.5";
+  version = "2.1.7";
 
   src = fetchFromGitHub {
     owner = "decred";
     repo = "dcrd";
     tag = "release-v${finalAttrs.version}";
-    hash = "sha256-EzNohMu0jLhQJwI16xKupH/riLKvtC1edMw5l6Bxj/I=";
+    hash = "sha256-9w3M2XlvylmdUmQOORTra9qxqLpsgnVzA7lk+Z1Qa5Q=";
   };
 
-  vendorHash = "sha256-iUfTHzwjG+TyaHyhs4MGBCvfxah+Wv1+syFkiiaMLeU=";
+  vendorHash = "sha256-oKlZnzW36BDJ0qpVSoJOLVhprd5iW6ZAt12Ifdf+FHQ=";
 
   subPackages = [
     "."
