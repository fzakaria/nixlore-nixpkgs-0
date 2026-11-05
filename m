From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oauth2-proxy: 7.15.5 -> 7.15.6
Date: Thu, 05 Nov 2026 20:18:16 +0000
Message-ID: <583771.patch.d1b434790568@nixpkgs.nixlore.dev>
In-Reply-To: <583771@nixpkgs.nixlore.dev>
References: <583771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583771/commits/d1b4347905688d9b2667757e95c9531dbbcded77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oauth2-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
index 5e49c32dc6f6..82423e9c3d75 100644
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
