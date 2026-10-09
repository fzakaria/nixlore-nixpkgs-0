From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bash-language-server: fix hash
Date: Fri, 09 Oct 2026 18:00:44 +0000
Message-ID: <572207.patch.ed0289833b86@nixpkgs.nixlore.dev>
In-Reply-To: <572207@nixpkgs.nixlore.dev>
References: <572207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572207/commits/ed0289833b861e50ce84950a21cbfccc10b7f78c
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ba/bash-language-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
index da4ef9ad4087..7d9c1f2e4ef3 100644
--- a/pkgs/by-name/ba/bash-language-server/package.nix
+++ b/pkgs/by-name/ba/bash-language-server/package.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 4;
-    hash = "sha256-NIoXHWxP26sz4WJ0zcG67sB8sr/FoEj06s2foc0hqNs=";
+    hash = "sha256-F5QfvN21SU4mJPZdc+Squ15yqdhvf6bvNueA4aZe06A=";
   };
 
   nativeBuildInputs = [
