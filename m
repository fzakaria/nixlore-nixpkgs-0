From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] caido: 0.53.1 -> 0.55.1
Date: Sun, 15 Feb 2026 20:17:02 +0000
Message-ID: <490815.patch.19dcb8f1dd09@nixpkgs.nixlore.dev>
In-Reply-To: <490815@nixpkgs.nixlore.dev>
References: <490815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490815/commits/19dcb8f1dd09a9d7c311961167c9bdca45fd0ba3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9eacf1415b8bf74a0c3afd75d743e8d5a5cda86e)
---
 pkgs/by-name/ca/caido/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
index c65606240b25..96648b79cffc 100644
--- a/pkgs/by-name/ca/caido/package.nix
+++ b/pkgs/by-name/ca/caido/package.nix
@@ -16,7 +16,7 @@ let
     "cli"
     "desktop"
   ];
-  version = "0.53.1";
+  version = "0.55.1";
 
   system = stdenv.hostPlatform.system;
   isLinux = stdenv.isLinux;
