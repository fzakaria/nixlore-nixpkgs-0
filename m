From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel-hashmap: 2.0.0 -> 2.1.0
Date: Fri, 06 Nov 2026 03:51:46 +0000
Message-ID: <583856.patch.b1a912382ea2@nixpkgs.nixlore.dev>
In-Reply-To: <583856@nixpkgs.nixlore.dev>
References: <583856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583856/commits/b1a912382ea2e39e8544d8e8325d592469e63a5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel-hashmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parallel-hashmap/package.nix b/pkgs/by-name/pa/parallel-hashmap/package.nix
index 54d23c8dc6ad..b7861a51a997 100644
--- a/pkgs/by-name/pa/parallel-hashmap/package.nix
+++ b/pkgs/by-name/pa/parallel-hashmap/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parallel-hashmap";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "greg7mdp";
     repo = "parallel-hashmap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JiDhEpAQyyPXGkY9DYLvJ2XW1Bp3Ex1iMtbzNdra95g=";
+    hash = "sha256-nvbt+gbWyyplZuMaga7QaKhWpwPCc0UDU88kkV6dGY8=";
   };
 
   postPatch = ''
