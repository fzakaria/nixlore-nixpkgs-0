From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] gowebly: use buildGoModule
Date: Fri, 13 Feb 2026 15:48:11 +0000
Message-ID: <490142.patch.560fbfa41f25@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142/commits/560fbfa41f254a2c7a0f5f9c7a984a687dbf86c1
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previously used Go version is end-of-life.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/go/gowebly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gowebly/package.nix b/pkgs/by-name/go/gowebly/package.nix
index 9dca725798f0..4acff5d8372e 100644
--- a/pkgs/by-name/go/gowebly/package.nix
+++ b/pkgs/by-name/go/gowebly/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  buildGo124Module,
+  buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
 }:
 
-buildGo124Module rec {
+buildGoModule rec {
   pname = "gowebly";
   version = "3.0.5";
 
