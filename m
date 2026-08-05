From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: 8.8.1 -> 8.10.0
Date: Wed, 05 Aug 2026 06:54:58 +0000
Message-ID: <549414.patch.de0860a63f61@nixpkgs.nixlore.dev>
In-Reply-To: <549414@nixpkgs.nixlore.dev>
References: <549414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549414/commits/de0860a63f619e97552e543b2a665f81b9eca8e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 6d85bbc63da3..03db35478693 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "redis";
-  version = "8.8.1";
+  version = "8.10.0";
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis";
     tag = finalAttrs.version;
-    hash = "sha256-VIzIv7NOmvuXygMXyWpYpnwKQ2rGguaGRd48/QjyYD8=";
+    hash = "sha256-ywSX682/CIqVzxACFTOhQ34VAEi6pYULDsus8lbih78=";
   };
 
   patches = lib.optional useSystemJemalloc (fetchpatch2 {
