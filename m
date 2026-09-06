From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipopt: 3.14.19 -> 3.14.20
Date: Sun, 06 Sep 2026 22:53:41 +0000
Message-ID: <560715.patch.98e931f5c8c8@nixpkgs.nixlore.dev>
In-Reply-To: <560715@nixpkgs.nixlore.dev>
References: <560715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560715/commits/98e931f5c8c891730ee74605357f537bfadaec08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipopt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/ipopt/package.nix b/pkgs/by-name/ip/ipopt/package.nix
index d61add939188..69879c408963 100644
--- a/pkgs/by-name/ip/ipopt/package.nix
+++ b/pkgs/by-name/ip/ipopt/package.nix
@@ -19,13 +19,13 @@ assert !mumps.mpiSupport;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipopt";
-  version = "3.14.19";
+  version = "3.14.20";
 
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "Ipopt";
     tag = "releases/${finalAttrs.version}";
-    hash = "sha256-85fUBMwQtG+RWQYk9YzdZYK3CYcDKgWroo4blhVWBzE=";
+    hash = "sha256-bQo/AxzbgKCnL8VZuvq/w3qgrtzg67kIOqQTa1zQuSY=";
   };
 
   outputs =
