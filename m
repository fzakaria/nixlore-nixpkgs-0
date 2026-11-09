From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucx: update homepage
Date: Mon, 09 Nov 2026 10:01:13 +0000
Message-ID: <585363.patch.918c907b6daf@nixpkgs.nixlore.dev>
In-Reply-To: <585363@nixpkgs.nixlore.dev>
References: <585363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585363/commits/918c907b6daf2d0c30db97b2a3c225e9e4aba6f0
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old homepage is no longer accesible
---
 pkgs/by-name/uc/ucx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix
index d1dd609b6709..14f7f50babb8 100644
--- a/pkgs/by-name/uc/ucx/package.nix
+++ b/pkgs/by-name/uc/ucx/package.nix
@@ -143,7 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Unified Communication X library";
-    homepage = "https://www.openucx.org";
+    homepage = "https://openucx.readthedocs.io";
     downloadPage = "https://github.com/openucx/ucx";
     changelog = "https://github.com/openucx/ucx/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
