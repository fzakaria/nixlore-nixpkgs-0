From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] Revert "nixos-install: set pname and version"
Date: Thu, 30 Jul 2026 22:41:04 +0000
Message-ID: <547573.patch.59474eab8827@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/59474eab88270640251cf4bc438d94317e002af6
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-install/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-install/package.nix b/pkgs/by-name/ni/nixos-install/package.nix
index ae72a5ad270e..babc3b14ad65 100644
--- a/pkgs/by-name/ni/nixos-install/package.nix
+++ b/pkgs/by-name/ni/nixos-install/package.nix
@@ -9,9 +9,7 @@
   nixosTests,
 }:
 replaceVarsWith {
-  pname = "nixos-install";
-  version = lib.trivial.release;
-
+  name = "nixos-install";
   src = ./nixos-install.sh;
 
   replacements = {
