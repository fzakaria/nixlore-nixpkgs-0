From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] brotli: adopt
Date: Sun, 11 Jan 2026 18:46:02 +0000
Message-ID: <479113.patch.6ffaae212fcb@nixpkgs.nixlore.dev>
In-Reply-To: <479113@nixpkgs.nixlore.dev>
References: <479113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479113/commits/6ffaae212fcb6cfc9cad4a799af6a6bf9074c751
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brotli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brotli/package.nix b/pkgs/by-name/br/brotli/package.nix
index ee1c8535c0af..24302b5fa0eb 100644
--- a/pkgs/by-name/br/brotli/package.nix
+++ b/pkgs/by-name/br/brotli/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
       https://datatracker.ietf.org/doc/html/rfc7932
     '';
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
     pkgConfigModules = [
       "libbrotlidec"
       "libbrotlienc"
