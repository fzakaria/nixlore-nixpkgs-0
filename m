From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pgpool: fix pname
Date: Wed, 28 Jan 2026 23:43:58 +0000
Message-ID: <484902.patch.10d3419dabad@nixpkgs.nixlore.dev>
In-Reply-To: <484902@nixpkgs.nixlore.dev>
References: <484902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484902/commits/10d3419dabad64977ef9407a88d7a582018f4762
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It _should_ be identical to the upstream package name.
> It _must not_ contain uppercase letters.
---
 pkgs/by-name/pg/pgpool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pg/pgpool/package.nix b/pkgs/by-name/pg/pgpool/package.nix
index b385cb2da582..9c2b1e6dfc40 100644
--- a/pkgs/by-name/pg/pgpool/package.nix
+++ b/pkgs/by-name/pg/pgpool/package.nix
@@ -14,7 +14,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "pgpool-II";
+  pname = "pgpool";
   version = "4.7.1";
 
   outputs = [
