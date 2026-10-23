From: "Aveline Noir" <jm5905938@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] smatch: add jm5905938 as maintainer
Date: Fri, 23 Oct 2026 10:48:42 +0000
Message-ID: <577754.patch.427072490311@nixpkgs.nixlore.dev>
In-Reply-To: <577754@nixpkgs.nixlore.dev>
References: <577754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577754/commits/4270724903117769dce2b93e33187fbe19115f39
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smatch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smatch/package.nix b/pkgs/by-name/sm/smatch/package.nix
index 1a576e78488d..209dbc09b525 100644
--- a/pkgs/by-name/sm/smatch/package.nix
+++ b/pkgs/by-name/sm/smatch/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Semantic analysis tool for C";
     homepage = "https://sparse.docs.kernel.org/";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.jm5905938 ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
   };
