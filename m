From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] libaom: 3.15.1 -> 3.15.2
Date: Sat, 07 Nov 2026 14:46:54 +0000
Message-ID: <584522.patch.bfc38511c4c6@nixpkgs.nixlore.dev>
In-Reply-To: <584522@nixpkgs.nixlore.dev>
References: <584522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584522/commits/bfc38511c4c6b2a54662a21011828ab3033d0e4a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9a04271edbdbbbbc70bc792850c65af08d91642)
---
 pkgs/by-name/li/libaom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
index fb5976f23267..15a5afaaa49f 100644
--- a/pkgs/by-name/li/libaom/package.nix
+++ b/pkgs/by-name/li/libaom/package.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libaom";
-  version = "3.15.1";
+  version = "3.15.2";
 
   src = fetchzip {
     url = "https://aomedia.googlesource.com/aom/+archive/v${finalAttrs.version}.tar.gz";
-    hash = "sha256-TlAgiu+vv2DkxVYvnPyX4UqYFyewkSuNB73gZCifCYM=";
+    hash = "sha256-RjAg0vm4uPQPiM48pObD6A87HMhBiwyV9CZ3a3qeJCo=";
     stripRoot = false;
   };
 
