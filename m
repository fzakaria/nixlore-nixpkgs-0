From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npiet: 1.3f -> 1.3h
Date: Thu, 19 Nov 2026 00:39:57 +0000
Message-ID: <590178.patch.424beb724d41@nixpkgs.nixlore.dev>
In-Reply-To: <590178@nixpkgs.nixlore.dev>
References: <590178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590178/commits/424beb724d41ca05a95b82b0eb696a9e25ca3925
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npiet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/np/npiet/package.nix b/pkgs/by-name/np/npiet/package.nix
index 9899a4db55fb..4f61759d8a3e 100644
--- a/pkgs/by-name/np/npiet/package.nix
+++ b/pkgs/by-name/np/npiet/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "npiet";
-  version = "1.3f";
+  version = "1.3h";
 
   src = fetchurl {
     url = "https://www.bertnase.de/npiet/npiet-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Le2FYGKr1zWZ6F4edozmvGC6LbItx9aptidj3KBLhVo=";
+    hash = "sha256-dC/+4tLjC4TnwSIIBq5aIznCCtLCg3fGYJYc9ETNj1k=";
   };
 
   buildInputs = [
