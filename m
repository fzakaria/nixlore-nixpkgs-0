From: "Matthew Wilding" <mbwilding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] typescript-go: buildGo125Module -> buildGo126Module
Date: Thu, 19 Mar 2026 07:17:49 +0000
Message-ID: <501241.patch.8d7324832b96@nixpkgs.nixlore.dev>
In-Reply-To: <501241@nixpkgs.nixlore.dev>
References: <501241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501241/commits/8d7324832b9632a8a9bfd5bb154eb555ae1d667d
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index ad2bbf27faa9..673bbea46743 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  buildGo125Module,
+  buildGo126Module,
   fetchFromGitHub,
   nix-update-script,
 }:
 
 let
-  buildGoModule = buildGo125Module;
+  buildGoModule = buildGo126Module;
 in
 buildGoModule {
   pname = "typescript-go";
