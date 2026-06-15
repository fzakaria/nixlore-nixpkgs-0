From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfaketime: structDeps -> strictDeps
Date: Mon, 15 Jun 2026 18:55:17 +0000
Message-ID: <532054.patch.2ba83f987baf@nixpkgs.nixlore.dev>
In-Reply-To: <532054@nixpkgs.nixlore.dev>
References: <532054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532054/commits/2ba83f987baf09304b58ff81c5c9a377883b41a3
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

typo in c9b84bea7611c54cf57768833a3b6a28775144e5
---
 pkgs/by-name/li/libfaketime/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
index 36874a53f40c..9500cdb60097 100644
--- a/pkgs/by-name/li/libfaketime/package.nix
+++ b/pkgs/by-name/li/libfaketime/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   __structuredAttrs = true;
-  structDeps = true;
+  strictDeps = true;
   enableParallelBuilding = true;
 
   meta = {
