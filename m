From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neowall: 0.8.0 -> 0.9.0
Date: Sat, 14 Nov 2026 19:47:40 +0000
Message-ID: <588318.patch.a55962f44a31@nixpkgs.nixlore.dev>
In-Reply-To: <588318@nixpkgs.nixlore.dev>
References: <588318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588318/commits/a55962f44a3138e54f11f720f5257a20259db829
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neowall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neowall/package.nix b/pkgs/by-name/ne/neowall/package.nix
index 592b3fb702f3..8f07c3bdb6a0 100644
--- a/pkgs/by-name/ne/neowall/package.nix
+++ b/pkgs/by-name/ne/neowall/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "neowall";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "1ay1";
     repo = "neowall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cQz/p1/s69ij4qWS0C7WSkLnqQKeLhAKZeG05XswFOc=";
+    hash = "sha256-UNk9lHebHJAYfsugvtdhOpEXpfp/wLi6OnXRj+WEJ6w=";
   };
 
   nativeBuildInputs = [
