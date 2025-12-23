From: "Jake Leahy" <jake@leahy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argo-workflows: Enable fish completions
Date: Tue, 23 Dec 2025 10:39:59 +0000
Message-ID: <473543.patch.9a38d638388e@nixpkgs.nixlore.dev>
In-Reply-To: <473543@nixpkgs.nixlore.dev>
References: <473543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473543/commits/9a38d638388e51f58a018dc520ec3c1ae8f3a270
X-GitHub-Login: ire4ever1190
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was added in https://github.com/argoproj/argo-workflows/pull/13128
---
 pkgs/by-name/ar/argo-workflows/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
index ccec9fd24637..3bb18cd36d0e 100644
--- a/pkgs/by-name/ar/argo-workflows/package.nix
+++ b/pkgs/by-name/ar/argo-workflows/package.nix
@@ -41,7 +41,7 @@ buildGoModule rec {
   ];
 
   postInstall = ''
-    for shell in bash zsh; do
+    for shell in bash zsh fish; do
       ${
         if (stdenv.buildPlatform == stdenv.hostPlatform) then
           "$out/bin/argo"
