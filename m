From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] serve: remove unused args
Date: Wed, 01 Jul 2026 16:43:47 +0000
Message-ID: <537492.patch.fb43d1f15711@nixpkgs.nixlore.dev>
In-Reply-To: <537492@nixpkgs.nixlore.dev>
References: <537492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537492/commits/fb43d1f15711a8066722010b7dd2175ab49db986
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e68093e1dbeb729f0efd855d6c72afd1fe1f5dd5)
---
 pkgs/by-name/se/serve/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/se/serve/package.nix b/pkgs/by-name/se/serve/package.nix
index 7c7cd1eb0713..66bc8a559f54 100644
--- a/pkgs/by-name/se/serve/package.nix
+++ b/pkgs/by-name/se/serve/package.nix
@@ -2,8 +2,6 @@
   buildNpmPackage,
   fetchFromGitHub,
   lib,
-  makeWrapper,
-  nodejs,
   pnpm_9,
   fetchPnpmDeps,
   pnpmConfigHook,
