From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtier-benchmark: 2.5.1 -> 2.5.2
Date: Wed, 07 Oct 2026 13:59:13 +0000
Message-ID: <571329.patch.3a54a86dc97a@nixpkgs.nixlore.dev>
In-Reply-To: <571329@nixpkgs.nixlore.dev>
References: <571329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571329/commits/3a54a86dc97a850ac5d41f6ab62733fbaa11143b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtier-benchmark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memtier-benchmark/package.nix b/pkgs/by-name/me/memtier-benchmark/package.nix
index 45c62296664e..085ae0504eac 100644
--- a/pkgs/by-name/me/memtier-benchmark/package.nix
+++ b/pkgs/by-name/me/memtier-benchmark/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "memtier-benchmark";
-  version = "2.5.1";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "memtier_benchmark";
     tag = finalAttrs.version;
-    hash = "sha256-SCKxiSbyIyL1sAYpFCJs4OiGZahGgRG1bDFgDO++t9Y=";
+    hash = "sha256-jqv/dtsVi1LVAVG8Z2mNpjrEfMkbhKghf/dGijzlvHs=";
   };
 
   nativeBuildInputs = [
