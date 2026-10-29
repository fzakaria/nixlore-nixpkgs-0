From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] ngtcp2-gnutls: 1.25.0 -> 1.26.0
Date: Thu, 29 Oct 2026 06:09:33 +0000
Message-ID: <580394.patch.9c53e2930c98@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/9c53e2930c98afc0f9d0fc892071ceb7a5c7facd
X-GitHub-Login: vcunat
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
