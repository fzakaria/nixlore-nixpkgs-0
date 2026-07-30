From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] Revert "nixos-enter: set pname and version"
Date: Thu, 30 Jul 2026 22:41:05 +0000
Message-ID: <547573.patch.02679254d1a1@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/02679254d1a1d2d5d663d32e6aca58457c80471a
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 27ffce9d573933f2931e7061e6e2cea00ca1797d.
---
 pkgs/by-name/ni/nixos-enter/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-enter/package.nix b/pkgs/by-name/ni/nixos-enter/package.nix
index 44dd978d4fd8..4839b3a34053 100644
--- a/pkgs/by-name/ni/nixos-enter/package.nix
+++ b/pkgs/by-name/ni/nixos-enter/package.nix
@@ -6,8 +6,7 @@
   util-linuxMinimal,
 }:
 replaceVarsWith {
-  pname = "nixos-enter";
-  version = lib.trivial.release;
+  name = "nixos-enter";
   src = ./nixos-enter.sh;
 
   replacements = {
