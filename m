From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dashy-ui: 4.9.19 -> 4.10.4
Date: Mon, 30 Nov 2026 22:23:16 +0000
Message-ID: <595821.patch.fb01dc63aa0e@nixpkgs.nixlore.dev>
In-Reply-To: <595821@nixpkgs.nixlore.dev>
References: <595821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595821/commits/fb01dc63aa0ea5d5ff1fc78b57f3a21648bb3dba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dashy-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
index f4cece73519a..dcc58d6eab0a 100644
--- a/pkgs/by-name/da/dashy-ui/package.nix
+++ b/pkgs/by-name/da/dashy-ui/package.nix
@@ -17,16 +17,16 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dashy-ui";
-  version = "4.9.19";
+  version = "4.10.4";
   src = fetchFromGitHub {
     owner = "lissy93";
     repo = "dashy";
     tag = finalAttrs.version;
-    hash = "sha256-2bKtOw2zw57mVwtbfThVXFEpJd9nssOuzjLTCv+J6Gg=";
+    hash = "sha256-5GVdWyyotjAOckBXRPQW+OGkYDMiamXuIGijejCpqDA=";
   };
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-tEk0nvNhcCwTg2Mw1mZ/Q6r40Gj+nJt4r6qVui2XsnM=";
+    hash = "sha256-Gp/j6uTP13lyPQ4izGxliuPJnzRtUSHKfhLA6x/vrCY=";
   };
 
   passthru = {
