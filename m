From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-rich-presence-plex: unpin buildGoModule
Date: Mon, 05 Oct 2026 05:26:06 +0000
Message-ID: <570387.patch.f93a4792c886@nixpkgs.nixlore.dev>
In-Reply-To: <570387@nixpkgs.nixlore.dev>
References: <570387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570387/commits/f93a4792c88648f497cc84d61fe8422758995215
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord-rich-presence-plex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/discord-rich-presence-plex/package.nix b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
index 494fa4a2d3be..995730e29d55 100644
--- a/pkgs/by-name/di/discord-rich-presence-plex/package.nix
+++ b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  buildGo126Module,
+  buildGoModule,
   buildNpmPackage,
 }:
 
@@ -27,7 +27,7 @@ let
     '';
   };
 in
-buildGo126Module {
+buildGoModule {
   inherit version src pname;
   subPackages = [ "server/main" ];
   env.GOEXPERIMENT = "jsonv2";
