From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jemalloc: fix src hash after 5.3.1 re-tag
Date: Sun, 26 Apr 2026 08:34:10 +0000
Message-ID: <513629.patch.7cbfe3026975@nixpkgs.nixlore.dev>
In-Reply-To: <513629@nixpkgs.nixlore.dev>
References: <513629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513629/commits/7cbfe3026975549a5f27ce370474ec17c24aba1d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original tarball is not in my store anymore, so I was unable to find
out what changed.
---
 pkgs/by-name/je/jemalloc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jemalloc/package.nix b/pkgs/by-name/je/jemalloc/package.nix
index 6a3820b08388..880e776d2dc0 100644
--- a/pkgs/by-name/je/jemalloc/package.nix
+++ b/pkgs/by-name/je/jemalloc/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jemalloc";
     repo = "jemalloc";
     tag = finalAttrs.version;
-    hash = "sha256-krm4ACTTYg8AltmxItWwECZuMGmpXQ7VVM3f4OqMMxc=";
+    hash = "sha256-uGQppR2LS/Hhx4eWnavPDW3tzMyI1Df4XYrWEMQwBuw=";
   };
 
   patches = [
