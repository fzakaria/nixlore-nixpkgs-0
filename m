From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-container-registry: fix by pinning back to go 1.24
Date: Wed, 10 Sep 2025 06:16:58 +0000
Message-ID: <441683.patch.64503e53414e@nixpkgs.nixlore.dev>
In-Reply-To: <441683@nixpkgs.nixlore.dev>
References: <441683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441683/commits/64503e53414e70744d8e5cd5b9541ffec9544e8a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/306376853/nixlog/4/tail
---
 pkgs/by-name/gi/gitlab-container-registry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
index 8d5ad1b4970b..38ebb7b4b294 100644
--- a/pkgs/by-name/gi/gitlab-container-registry/package.nix
+++ b/pkgs/by-name/gi/gitlab-container-registry/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  buildGoModule,
+  buildGo124Module,
   fetchFromGitLab,
 }:
 
-buildGoModule rec {
+buildGo124Module rec {
   pname = "gitlab-container-registry";
   version = "4.27.0";
   rev = "v${version}-gitlab-ahmed-master-test";
