From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neowall: 0.7.2 -> 0.8.0
Date: Mon, 26 Oct 2026 14:19:28 +0000
Message-ID: <579242.patch.180cd5005b69@nixpkgs.nixlore.dev>
In-Reply-To: <579242@nixpkgs.nixlore.dev>
References: <579242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579242/commits/180cd5005b699e58acfa9bd95b4c0324ca420b09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neowall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neowall/package.nix b/pkgs/by-name/ne/neowall/package.nix
index cb342118d3af..592b3fb702f3 100644
--- a/pkgs/by-name/ne/neowall/package.nix
+++ b/pkgs/by-name/ne/neowall/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neowall";
-  version = "0.7.2";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "1ay1";
     repo = "neowall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-er6TL3BvH8vN+IcaAwF8yc9lNbHxMNehQySIv6ECjzk=";
+    hash = "sha256-cQz/p1/s69ij4qWS0C7WSkLnqQKeLhAKZeG05XswFOc=";
   };
 
   nativeBuildInputs = [
