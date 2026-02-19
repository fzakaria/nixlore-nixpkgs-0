From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/45] yafetch: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:37:15 +0000
Message-ID: <492165.patch.92dd4fc5c96e@nixpkgs.nixlore.dev>
In-Reply-To: <492165@nixpkgs.nixlore.dev>
References: <492165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492165/commits/92dd4fc5c96e818c1d2b5942433597f9c6e46f83
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yafetch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yafetch/package.nix b/pkgs/by-name/ya/yafetch/package.nix
index a52d9d0660cb..5515650b8f0c 100644
--- a/pkgs/by-name/ya/yafetch/package.nix
+++ b/pkgs/by-name/ya/yafetch/package.nix
@@ -24,7 +24,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   '';
 
   # Fixes installation path
-  PREFIX = placeholder "out";
+  env.PREFIX = placeholder "out";
 
   meta = {
     homepage = "https://github.com/kira64xyz/yafetch";
