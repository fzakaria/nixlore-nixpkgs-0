From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmake: 3.1.0 -> 3.1.1
Date: Wed, 02 Sep 2026 13:08:40 +0000
Message-ID: <559136.patch.9acfe8dcfbac@nixpkgs.nixlore.dev>
In-Reply-To: <559136@nixpkgs.nixlore.dev>
References: <559136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559136/commits/9acfe8dcfbacc336f5ba326aa986184b7750958e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmake/package.nix b/pkgs/by-name/xm/xmake/package.nix
index eb9a2303e9ac..115c2ff5ad7b 100644
--- a/pkgs/by-name/xm/xmake/package.nix
+++ b/pkgs/by-name/xm/xmake/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmake";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "xmake-io";
     repo = "xmake";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gcPOOAS1JSze+sgeWzGvXijxDmuJKbuNFP0MX2D4Rtg=";
+    hash = "sha256-AzGHE1VAsS7CMU5HE177eoUg5DDwPf74rf5iwsGuGqg=";
     fetchSubmodules = true;
   };
 
