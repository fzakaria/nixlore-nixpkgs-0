From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m2-planet: 1.11.0 -> 1.12.0
Date: Wed, 20 Aug 2025 12:39:16 +0000
Message-ID: <435253.patch.8e4f0fcc1718@nixpkgs.nixlore.dev>
In-Reply-To: <435253@nixpkgs.nixlore.dev>
References: <435253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435253/commits/8e4f0fcc17184c8eee13856cb56778edd1b39c28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m2/m2-planet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/m2/m2-planet/package.nix b/pkgs/by-name/m2/m2-planet/package.nix
index b99706aa786c..2fd86da7f1ba 100644
--- a/pkgs/by-name/m2/m2-planet/package.nix
+++ b/pkgs/by-name/m2/m2-planet/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "m2-planet";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "oriansj";
     repo = "M2-Planet";
     rev = "Release_${finalAttrs.version}";
-    hash = "sha256-xVwUO67PlRiBj/YBnnTXFGh3jH470fcbaNjABoyYes4=";
+    hash = "sha256-qig+E9rrg168yYTR5n1Y9Iqy1NX+8GOraMhsr7id4lk=";
   };
 
   # Don't use vendored M2libc
