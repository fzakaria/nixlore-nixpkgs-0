From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] criticality-score: fix build by pinning back to go 1.24
Date: Sat, 13 Sep 2025 09:01:56 +0000
Message-ID: <442575.patch.58a1fc2a07c4@nixpkgs.nixlore.dev>
In-Reply-To: <442575@nixpkgs.nixlore.dev>
References: <442575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442575/commits/58a1fc2a07c41f2c5953fad6143f13aff191aa66
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/307080674/nixlog/1/tail
---
 pkgs/by-name/cr/criticality-score/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/criticality-score/package.nix b/pkgs/by-name/cr/criticality-score/package.nix
index 3a85bcfd4f85..9d1409248466 100644
--- a/pkgs/by-name/cr/criticality-score/package.nix
+++ b/pkgs/by-name/cr/criticality-score/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  buildGoModule,
+  buildGo124Module,
   fetchFromGitHub,
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGo124Module rec {
   pname = "criticality-score";
   version = "2.0.4";
 
