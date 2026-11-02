From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngtcp2-gnutls: 1.25.0 -> 1.26.0
Date: Mon, 02 Nov 2026 16:03:29 +0000
Message-ID: <582294.patch.9c53e2930c98@nixpkgs.nixlore.dev>
In-Reply-To: <582294@nixpkgs.nixlore.dev>
References: <582294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582294/commits/9c53e2930c98afc0f9d0fc892071ceb7a5c7facd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngtcp2-gnutls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/ngtcp2-gnutls/package.nix b/pkgs/by-name/ng/ngtcp2-gnutls/package.nix
index f8cd85c6a9f9..1eefb9c265cd 100644
--- a/pkgs/by-name/ng/ngtcp2-gnutls/package.nix
+++ b/pkgs/by-name/ng/ngtcp2-gnutls/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ngtcp2";
-  version = "1.25.0";
+  version = "1.26.0";
 
   src = fetchFromGitHub {
     owner = "ngtcp2";
     repo = "ngtcp2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BBV4nNtSWQOFuwVOeH3LJEUeF7v4LVhGbfcrkroBAvc=";
+    hash = "sha256-Jwois2pqZWm5NwFbmQdYtHC5gEKcVYU1iBr0UVV+Wow=";
   };
 
   outputs = [
