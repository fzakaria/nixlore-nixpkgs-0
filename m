From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p4est-sc-dbg: 2.8.7 -> 2.8.8
Date: Mon, 23 Nov 2026 21:19:25 +0000
Message-ID: <592266.patch.85ffc2192659@nixpkgs.nixlore.dev>
In-Reply-To: <592266@nixpkgs.nixlore.dev>
References: <592266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592266/commits/85ffc219265902fb1627130a4d2913b04c46560a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p4/p4est-sc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/p4/p4est-sc/package.nix b/pkgs/by-name/p4/p4est-sc/package.nix
index 418da4a7886f..d505c1b7abba 100644
--- a/pkgs/by-name/p4/p4est-sc/package.nix
+++ b/pkgs/by-name/p4/p4est-sc/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "p4est-sc";
-  version = "2.8.7";
+  version = "2.8.8";
 
   src = fetchFromGitHub {
     owner = "cburstedde";
     repo = "libsc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oeEYNaYx1IdEWefctgUZVUa6wnb8K3z5Il2Y9MtQwBc=";
+    hash = "sha256-hm2dUrYAfoHucqAJPv5tMRROkCicY+HpGC37iLHEn8c=";
   };
 
   strictDeps = true;
