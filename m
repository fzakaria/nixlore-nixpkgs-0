From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple64: fix strictDeps attribute
Date: Tue, 16 Jun 2026 20:26:38 +0000
Message-ID: <532452.patch.aff1c00c8036@nixpkgs.nixlore.dev>
In-Reply-To: <532452@nixpkgs.nixlore.dev>
References: <532452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532452/commits/aff1c00c80369cf1a034dd79d97f538cb6684220
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simple64/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simple64/package.nix b/pkgs/by-name/si/simple64/package.nix
index 49457d450826..eb3c47c4fb58 100644
--- a/pkgs/by-name/si/simple64/package.nix
+++ b/pkgs/by-name/si/simple64/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${cheats-json} cheats.json
   '';
 
-  stictDeps = true;
+  strictDeps = true;
 
   nativeBuildInputs = [
     qt6.wrapQtAppsHook
