From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] dux-search: pin go version
Date: Sun, 08 Nov 2026 18:45:21 +0000
Message-ID: <585044.patch.92462f16ad80@nixpkgs.nixlore.dev>
In-Reply-To: <585044@nixpkgs.nixlore.dev>
References: <585044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585044/commits/92462f16ad8069aeed64dc67677c054d86b6a243
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-search/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-search/package.nix b/pkgs/by-name/du/dux-search/package.nix
index 1b4450ea0b95..fb5b003501f4 100644
--- a/pkgs/by-name/du/dux-search/package.nix
+++ b/pkgs/by-name/du/dux-search/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "dux-search";
   version = "2.1.1";
 
