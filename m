From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oauth2-proxy: 7.15.5 -> 7.15.6
Date: Fri, 06 Nov 2026 13:45:07 +0000
Message-ID: <584020.patch.de77c154c7fc@nixpkgs.nixlore.dev>
In-Reply-To: <584020@nixpkgs.nixlore.dev>
References: <584020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584020/commits/de77c154c7fcfa0d8b3acda5eec0b9d34cfaf039
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1b4347905688d9b2667757e95c9531dbbcded77)
---
 pkgs/by-name/oa/oauth2-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
index 32be6846528c..92e2294532a2 100644
--- a/pkgs/by-name/oa/oauth2-proxy/package.nix
+++ b/pkgs/by-name/oa/oauth2-proxy/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "oauth2-proxy";
-  version = "7.15.5";
+  version = "7.15.6";
 
   src = fetchFromGitHub {
     repo = "oauth2-proxy";
     owner = "oauth2-proxy";
-    sha256 = "sha256-X63Bea/0ZiyqbNt6B+3J//dGkAmbT1Qon9hCsGJEVqo=";
+    sha256 = "sha256-MKKJol0nK/isXqYwemvASI/DPIhGKvCUHrFfT3Y+LQM=";
     rev = "v${version}";
   };
 
-  vendorHash = "sha256-tgSu/YWL+cvsTs9QUo157dfVIZkPoyux4rgvhMvflMY=";
+  vendorHash = "sha256-KAMFvTbJ3v5Vast4BoKtCpMHHZisva5RjrTY4wzlgiQ=";
 
   # Taken from https://github.com/oauth2-proxy/oauth2-proxy/blob/master/Makefile
   ldflags = [ "-X github.com/oauth2-proxy/oauth2-proxy/v7/pkg/version.VERSION=v${version}" ];
