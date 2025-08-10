From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] psitransfer: use tag in fetchFromGitHub
Date: Sun, 10 Aug 2025 11:52:07 +0000
Message-ID: <432504.patch.ccdc5d969248@nixpkgs.nixlore.dev>
In-Reply-To: <432504@nixpkgs.nixlore.dev>
References: <432504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432504/commits/ccdc5d9692481ec93fa49d9699a52f3ff3acc74a
X-GitHub-Login: Sean-on-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8eee960161e54b3aa84384247f46e993881d7632)
---
 pkgs/by-name/ps/psitransfer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ps/psitransfer/package.nix b/pkgs/by-name/ps/psitransfer/package.nix
index 8da34ca2375c..b8aa9b669c93 100644
--- a/pkgs/by-name/ps/psitransfer/package.nix
+++ b/pkgs/by-name/ps/psitransfer/package.nix
@@ -13,7 +13,7 @@ buildNpmPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "psi-4ward";
     repo = "psitransfer";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-5o4QliAXgSZekIy0CNWfEuOxNl0uetL8C8RKUJ8HsNA=";
   };
 
