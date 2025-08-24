From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mirage-mtime: 5.0.0 -> 5.2.0
Date: Sun, 24 Aug 2025 13:32:47 +0000
Message-ID: <436474.patch.9b20aeaf34d4@nixpkgs.nixlore.dev>
In-Reply-To: <436474@nixpkgs.nixlore.dev>
References: <436474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436474/commits/9b20aeaf34d48abf54d0dcdc71372b51660b92d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mirage-mtime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mirage-mtime/default.nix b/pkgs/development/ocaml-modules/mirage-mtime/default.nix
index 5293a65c7eee..e2e7aec70a56 100644
--- a/pkgs/development/ocaml-modules/mirage-mtime/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-mtime/default.nix
@@ -3,7 +3,7 @@
   fetchurl,
   buildDunePackage,
   mtime,
-  version ? "5.0.0",
+  version ? "5.2.0",
 }:
 
 buildDunePackage {
@@ -13,7 +13,7 @@ buildDunePackage {
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-mtime/releases/download/v${version}/mirage-mtime-${version}.tbz";
-    hash = "sha256-IwdaAyZyj8gfRPxQP9SOwb28AbtVy9PY7qcr0Pns9GU=";
+    hash = "sha256-kaBDUqQF1SFecku85iRnX9ji18TjbTIlz4BlRuRAib8=";
   };
 
   propagatedBuildInputs = [
