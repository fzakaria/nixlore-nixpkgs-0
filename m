From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oauth2-proxy: use go 1.25 to unbreak build
Date: Sun, 23 Nov 2025 01:08:07 +0000
Message-ID: <464151.patch.2ece605eddfd@nixpkgs.nixlore.dev>
In-Reply-To: <464151@nixpkgs.nixlore.dev>
References: <464151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464151/commits/2ece605eddfd0a78b9f4f87909b283a5f8a566ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oauth2-proxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
index 7107165889fb..81ad7c00d67b 100644
--- a/pkgs/by-name/oa/oauth2-proxy/package.nix
+++ b/pkgs/by-name/oa/oauth2-proxy/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  buildGoModule,
+  buildGo125Module,
   fetchFromGitHub,
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGo125Module rec {
   pname = "oauth2-proxy";
   version = "7.13.0";
 
