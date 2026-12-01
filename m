From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umami: update to nodejs_26
Date: Tue, 01 Dec 2026 12:46:53 +0000
Message-ID: <596093.patch.c29d5ce723aa@nixpkgs.nixlore.dev>
In-Reply-To: <596093@nixpkgs.nixlore.dev>
References: <596093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596093/commits/c29d5ce723aa450c9cc9dbd2317e47454e0a3b70
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 22935fa4cfd4a71d0a26a9ca377d6d0f240aae70)
---
 pkgs/by-name/um/umami/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index 6c1d1e458748..d8c32e4fcdbe 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -7,7 +7,7 @@
   inter,
   makeWrapper,
   nixosTests,
-  nodejs,
+  nodejs_26,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpmBuildHook,
@@ -23,6 +23,7 @@
 }:
 let
   pnpm = pnpm_12;
+  nodejs = nodejs_26;
 
   sources = lib.importJSON ./sources.json;
 
