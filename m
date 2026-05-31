From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] flint: add wegank as maintainer
Date: Sun, 31 May 2026 19:16:35 +0000
Message-ID: <526464.patch.12d5b3fca210@nixpkgs.nixlore.dev>
In-Reply-To: <526464@nixpkgs.nixlore.dev>
References: <526464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526464/commits/12d5b3fca210c7ef8b1a37084fcaa1f9b82b2332
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flint/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flint/package.nix b/pkgs/by-name/fl/flint/package.nix
index 2f26e91bd5a4..27d9b48f0940 100644
--- a/pkgs/by-name/fl/flint/package.nix
+++ b/pkgs/by-name/fl/flint/package.nix
@@ -88,7 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Fast Library for Number Theory";
     license = lib.licenses.lgpl3Plus;
-    maintainers = [ lib.maintainers.smasher164 ];
+    maintainers = [
+      lib.maintainers.smasher164
+      lib.maintainers.wegank
+    ];
     teams = [ lib.teams.sage ];
     platforms = lib.platforms.all;
     homepage = "https://www.flintlib.org/";
