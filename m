From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile-gnutls: update homepage
Date: Thu, 22 Oct 2026 13:35:17 +0000
Message-ID: <577374.patch.47e33c451799@nixpkgs.nixlore.dev>
In-Reply-To: <577374@nixpkgs.nixlore.dev>
References: <577374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577374/commits/47e33c4517997daec4a0a7c41a50cfa1a4a18f25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-gnutls/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guile-gnutls/package.nix b/pkgs/by-name/gu/guile-gnutls/package.nix
index b629234ae281..728271d99faf 100644
--- a/pkgs/by-name/gu/guile-gnutls/package.nix
+++ b/pkgs/by-name/gu/guile-gnutls/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   guileImportsCheck = [ "gnutls" ];
 
   meta = {
-    homepage = "https://gitlab.com/gnutls/guile/";
+    homepage = "https://codeberg.org/guile-gnutls/guile-gnutls";
     description = "Guile bindings for GnuTLS library";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
