From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gssdp_1_6: remove unused Python input
Date: Mon, 15 Jun 2026 16:19:37 +0000
Message-ID: <532012.patch.4b7c9730a83a@nixpkgs.nixlore.dev>
In-Reply-To: <532012@nixpkgs.nixlore.dev>
References: <532012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532012/commits/4b7c9730a83a36bd4ab0991f31d2304bc30c031a
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to have done anything since it was introduced.  I
checked the original source tarball.

Fixes: b30e56bddfc2 ("gssdp: 1.2.3 → 1.4.0.1")
---
 pkgs/by-name/gs/gssdp_1_6/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gs/gssdp_1_6/package.nix b/pkgs/by-name/gs/gssdp_1_6/package.nix
index b4d8daba12c1..e895dbe049d0 100644
--- a/pkgs/by-name/gs/gssdp_1_6/package.nix
+++ b/pkgs/by-name/gs/gssdp_1_6/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     gobject-introspection
     vala
     gi-docgen
-    python3
   ];
 
   buildInputs = [
