From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cdecl: enableParallelBuilding
Date: Sun, 18 Oct 2026 05:51:43 +0000
Message-ID: <575496.patch.b4ec82d10d59@nixpkgs.nixlore.dev>
In-Reply-To: <575496@nixpkgs.nixlore.dev>
References: <575496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575496/commits/b4ec82d10d59f94edd059dcc21d5a054e8c03357
X-GitHub-Login: zirancumin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdecl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
index 93d93d6d5535..6b81f241b636 100644
--- a/pkgs/by-name/cd/cdecl/package.nix
+++ b/pkgs/by-name/cd/cdecl/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ readline ];
 
+  enableParallelBuilding = true;
+
   env = {
     NIX_CFLAGS_COMPILE = toString (
       [
