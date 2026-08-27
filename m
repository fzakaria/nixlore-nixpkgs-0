From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] gitlab-container-registry: buildGo125Module -> buildGoModule
Date: Thu, 27 Aug 2026 19:19:18 +0000
Message-ID: <557134.patch.30979faff43f@nixpkgs.nixlore.dev>
In-Reply-To: <557134@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134/commits/30979faff43f68e82b8d4d395662d8a3166e025a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitlab-container-registry appears to build fine with this unpinned.
originally pinned in 72738526b5e0e1928c4466558c932e6efc2c4efe.
---
 pkgs/by-name/gi/gitlab-container-registry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
index 997a8a489067..f8ed10c246e1 100644
--- a/pkgs/by-name/gi/gitlab-container-registry/package.nix
+++ b/pkgs/by-name/gi/gitlab-container-registry/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  buildGo125Module,
+  buildGoModule,
   fetchFromGitLab,
 }:
 
-buildGo125Module rec {
+buildGoModule rec {
   pname = "gitlab-container-registry";
   version = "4.41.0";
   rev = "v${version}-gitlab";
