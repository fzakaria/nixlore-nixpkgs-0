From: "Sylvester Roos" <sylvester@sylvesterroos.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kamal-proxy: build with Go 1.27
Date: Tue, 03 Nov 2026 09:49:59 +0000
Message-ID: <582614.patch.483e82c8faaa@nixpkgs.nixlore.dev>
In-Reply-To: <582614@nixpkgs.nixlore.dev>
References: <582614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582614/commits/483e82c8faaac0bb0f5f1ab0ee166ce48e6eec2f
X-GitHub-Login: sylvesterroos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kamal-proxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kamal-proxy/package.nix b/pkgs/by-name/ka/kamal-proxy/package.nix
index 00255cb3e2b5..33321fdaeff0 100644
--- a/pkgs/by-name/ka/kamal-proxy/package.nix
+++ b/pkgs/by-name/ka/kamal-proxy/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "kamal-proxy";
   version = "0.9.2";
 
