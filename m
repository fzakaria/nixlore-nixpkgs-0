From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gforth: 0.7.9_20260715 -> 0.7.9_20260729
Date: Tue, 28 Jul 2026 12:54:29 +0000
Message-ID: <546663.patch.239196586c77@nixpkgs.nixlore.dev>
In-Reply-To: <546663@nixpkgs.nixlore.dev>
References: <546663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546663/commits/239196586c77183fb72658ebc7989953131b51b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gforth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gf/gforth/package.nix b/pkgs/by-name/gf/gforth/package.nix
index 9c00c810a71a..a00552bf28fe 100644
--- a/pkgs/by-name/gf/gforth/package.nix
+++ b/pkgs/by-name/gf/gforth/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gforth";
-  version = "0.7.9_20260715";
+  version = "0.7.9_20260729";
 
   src = fetchFromGitHub {
     owner = "forthy42";
     repo = "gforth";
     rev = finalAttrs.version;
-    hash = "sha256-cMVvNSDRN3384e5gX62sApO6mM3lxIEeO2ZRtJSmcHc=";
+    hash = "sha256-yI1cXsz5k5Uv1mEI9zXNkmag2EOUDJgeuYzwD8Ht6p8=";
   };
 
   patches = [ ./use-nproc-instead-of-fhs.patch ];
