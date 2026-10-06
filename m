From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quarkus: 3.39.5 -> 3.40.1
Date: Tue, 06 Oct 2026 14:07:13 +0000
Message-ID: <570896.patch.db0bb1dcab5c@nixpkgs.nixlore.dev>
In-Reply-To: <570896@nixpkgs.nixlore.dev>
References: <570896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570896/commits/db0bb1dcab5c879c8cb5914a20f958430bcf592d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quarkus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
index 9f525916197f..5bfcf7c92ca4 100644
--- a/pkgs/by-name/qu/quarkus/package.nix
+++ b/pkgs/by-name/qu/quarkus/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quarkus-cli";
-  version = "3.39.5";
+  version = "3.40.1";
 
   src = fetchurl {
     url = "https://github.com/quarkusio/quarkus/releases/download/${finalAttrs.version}/quarkus-cli-${finalAttrs.version}.tar.gz";
-    hash = "sha256-jVokge3colai8SC5HrB9EFsq6Gv7IPQn4193fpdbLnk=";
+    hash = "sha256-xLYufIcJ2W5Zqp3EoXapGBPSpVpDlQ0W0vyKMcNVzJo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
