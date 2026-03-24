From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gotosocial: buildGoModule124 -> buildGoModule125
Date: Tue, 24 Mar 2026 12:50:37 +0000
Message-ID: <503041.patch.cad4b6c709a6@nixpkgs.nixlore.dev>
In-Reply-To: <503041@nixpkgs.nixlore.dev>
References: <503041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503041/commits/cad4b6c709a6e4acd0ada70f755035be958e70ef
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0011f508688898d6e1319c9fd423b38c9c3ce17c)
---
 pkgs/by-name/go/gotosocial/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index 58495afa23e7..7f674be42123 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGo124Module,
+  buildGo125Module,
   fetchFromCodeberg,
   fetchYarnDeps,
   nodejs,
@@ -9,7 +9,7 @@
   nixosTests,
   nix-update-script,
 }:
-buildGo124Module (finalAttrs: {
+buildGo125Module (finalAttrs: {
   pname = "gotosocial";
   version = "0.21.2";
 
