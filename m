From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sunshine: remove cudaPackages.cudatoolkit
Date: Wed, 08 Jul 2026 06:58:57 +0000
Message-ID: <539485.patch.1423ce6c16ce@nixpkgs.nixlore.dev>
In-Reply-To: <539485@nixpkgs.nixlore.dev>
References: <539485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539485/commits/1423ce6c16ce9c4b12998956a3d4584736c5b126
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/su/sunshine/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 41618a442b1e..e36ee2f8e308 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -226,7 +226,6 @@ stdenv'.mkDerivation (finalAttrs: {
     libnotify
   ]
   ++ lib.optionals cudaSupport [
-    cudaPackages.cudatoolkit
     cudaPackages.cuda_cudart
   ]
   ++ lib.optionals isDarwin [
