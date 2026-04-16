From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] authelia: use buildGo125Module
Date: Thu, 16 Apr 2026 22:15:39 +0000
Message-ID: <510723.patch.1bc96f5fb904@nixpkgs.nixlore.dev>
In-Reply-To: <510723@nixpkgs.nixlore.dev>
References: <510723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510723/commits/1bc96f5fb9049d53b84efd5cae42884cefd06b85
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previously used Go version is end-of-life.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
(cherry picked from commit a0f5ca8d86ce6cc9592fcb5f3323b7024ea87b58)
---
 pkgs/by-name/au/authelia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/authelia/package.nix b/pkgs/by-name/au/authelia/package.nix
index c4a5275c7e69..fe01b6959614 100644
--- a/pkgs/by-name/au/authelia/package.nix
+++ b/pkgs/by-name/au/authelia/package.nix
@@ -6,7 +6,7 @@
   pnpmConfigHook,
   pnpm,
   fetchFromGitHub,
-  buildGo124Module,
+  buildGo125Module,
   installShellFiles,
   callPackage,
   nixosTests,
@@ -22,7 +22,7 @@
 }:
 
 let
-  buildGoModule = buildGo124Module;
+  buildGoModule = buildGo125Module;
 
   inherit (import ./sources.nix { inherit fetchFromGitHub; })
     pname
