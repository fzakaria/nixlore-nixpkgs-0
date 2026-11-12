From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p11-kit: 0.26.5 -> 0.26.6
Date: Thu, 12 Nov 2026 16:19:58 +0000
Message-ID: <587261.patch.ff33aef480ed@nixpkgs.nixlore.dev>
In-Reply-To: <587261@nixpkgs.nixlore.dev>
References: <587261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587261/commits/ff33aef480eda7cd9083979b985839cd6ab2616d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p1/p11-kit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/p1/p11-kit/package.nix b/pkgs/by-name/p1/p11-kit/package.nix
index c9a954d7809a..fe07d4e02c23 100644
--- a/pkgs/by-name/p1/p11-kit/package.nix
+++ b/pkgs/by-name/p1/p11-kit/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "p11-kit";
-  version = "0.26.5";
+  version = "0.26.6";
 
   src = fetchFromGitHub {
     owner = "p11-glue";
     repo = "p11-kit";
     tag = finalAttrs.version;
-    hash = "sha256-KfMdSxCYnAFns6z1G+PMwRsGJjduQROxwYH1lj61SB0=";
+    hash = "sha256-klGDxSFZf5t2QsGbOuBvhuxCfcCWum2te686PQWZsLA=";
     fetchSubmodules = true;
   };
 
