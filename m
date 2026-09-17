From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bash-language-server: 5.6.0 -> 5.8.0
Date: Thu, 17 Sep 2026 10:58:27 +0000
Message-ID: <564172.patch.44e350d825f7@nixpkgs.nixlore.dev>
In-Reply-To: <564172@nixpkgs.nixlore.dev>
References: <564172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564172/commits/44e350d825f7ad994e7f0772409472c3d10477c2
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash-language-server/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
index 25082728cfd9..d42d3d5e6c09 100644
--- a/pkgs/by-name/ba/bash-language-server/package.nix
+++ b/pkgs/by-name/ba/bash-language-server/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  pnpm_10,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs-slim,
@@ -13,13 +13,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bash-language-server";
-  version = "5.6.0";
+  version = "5.8.0";
 
   src = fetchFromGitHub {
     owner = "bash-lsp";
     repo = "bash-language-server";
     tag = "server-${finalAttrs.version}";
-    hash = "sha256-Pe32lQSlyWcyUbqwhfoulwNwhrnWdRcKFIl3Jj0Skac=";
+    hash = "sha256-r7X/Ztyl+bXVW02LdCStGMsBM9EJC7GwntkDh6OmQgc=";
   };
 
   pnpmWorkspaces = [ "bash-language-server" ];
@@ -30,15 +30,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       src
       pnpmWorkspaces
       ;
-    pnpm = pnpm_10;
-    fetcherVersion = 3;
-    hash = "sha256-6i+1V3ZkjiJ/IXDun3JfwmfDOiemxCmAXMzS/rGT6ZU=";
+    pnpm = pnpm_12;
+    fetcherVersion = 4;
+    hash = "sha256-WaqagcWZbZYYwkuC5fRv6PjgzLDAwKIGahbYfi2WJec=";
   };
 
   nativeBuildInputs = [
     nodejs-slim
     pnpmConfigHook
-    pnpm_10
+    pnpm_12
     makeBinaryWrapper
     versionCheckHook
   ];
