From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] filebrowser: unpin nodejs and switch to slim
Date: Sat, 13 Jun 2026 10:04:47 +0000
Message-ID: <531316.patch.b759832e3a24@nixpkgs.nixlore.dev>
In-Reply-To: <531316@nixpkgs.nixlore.dev>
References: <531316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531316/commits/b759832e3a2404fa051ae31d835a0df0eaa89dfa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 061f52e7b342cbff501890f83cd018190d70b6ef)
---
 pkgs/by-name/fi/filebrowser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
index 3adfbf9da5f4..a2659354942e 100644
--- a/pkgs/by-name/fi/filebrowser/package.nix
+++ b/pkgs/by-name/fi/filebrowser/package.nix
@@ -6,7 +6,7 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpmBuildHook,
-  nodejs_24,
+  nodejs-slim,
   pnpm_10,
   nix-update-script,
   nixosTests,
@@ -29,7 +29,7 @@ let
     sourceRoot = "${src.name}/frontend";
 
     nativeBuildInputs = [
-      nodejs_24
+      nodejs-slim
       pnpmConfigHook
       pnpmBuildHook
       pnpm_10
