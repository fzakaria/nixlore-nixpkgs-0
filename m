From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] gotosocial: use buildGo125Module
Date: Fri, 13 Feb 2026 15:48:12 +0000
Message-ID: <490142.patch.0011f5086888@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142/commits/0011f508688898d6e1319c9fd423b38c9c3ce17c
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previously used Go version is end-of-life.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/go/gotosocial/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index 5188263f0652..ac858eb3f526 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchurl,
   fetchFromCodeberg,
-  buildGo124Module,
+  buildGo125Module,
   nixosTests,
 }:
 let
@@ -16,7 +16,7 @@ let
     hash = "sha256-Xh4SgzBG2Cm4SaMb9lebW/gBv94HuVXNSjd8L+bowUg=";
   };
 in
-buildGo124Module rec {
+buildGo125Module rec {
   inherit version;
   pname = repo;
 
