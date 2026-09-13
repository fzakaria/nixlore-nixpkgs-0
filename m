From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] sparkle: pin to pnpm 11
Date: Sun, 13 Sep 2026 16:01:16 +0000
Message-ID: <562930.patch.63c40b4e48c5@nixpkgs.nixlore.dev>
In-Reply-To: <562930@nixpkgs.nixlore.dev>
References: <562930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562930/commits/63c40b4e48c5b358e4a3e293ddc3d7c9b0808402
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sparkle/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
index aa881a05bce2..3f3ac2be4e4c 100644
--- a/pkgs/by-name/sp/sparkle/package.nix
+++ b/pkgs/by-name/sp/sparkle/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
   buildNpmPackage,
   fetchFromGitHub,
-  pnpm,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   makeWrapper,
@@ -22,6 +22,8 @@
 }:
 
 let
+  pnpm = pnpm_11;
+
   sparkle-service = buildGoModule {
     pname = "sparkle-service";
     version = "0-unstable-2026-08-02";
