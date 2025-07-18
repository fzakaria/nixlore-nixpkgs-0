From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimblast: 0.1-unstable-2025-07-09 -> 0.1-unstable-2025-07-18
Date: Fri, 18 Jul 2025 19:35:22 +0000
Message-ID: <426468.patch.f48df48c656f@nixpkgs.nixlore.dev>
In-Reply-To: <426468@nixpkgs.nixlore.dev>
References: <426468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426468/commits/f48df48c656f17bbe2641c8a658d26fd7ab09e9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimblast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grimblast/package.nix b/pkgs/by-name/gr/grimblast/package.nix
index 038aaa0db47d..028f1e09896c 100644
--- a/pkgs/by-name/gr/grimblast/package.nix
+++ b/pkgs/by-name/gr/grimblast/package.nix
@@ -18,13 +18,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grimblast";
-  version = "0.1-unstable-2025-07-09";
+  version = "0.1-unstable-2025-07-18";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "contrib";
-    rev = "34d0c01910552b873a07c96921ef70e32bf369a2";
-    hash = "sha256-dyzDJvt8IVgHJVmpnw1mueHHSLYnChW1XMkwz9WUBZ8=";
+    rev = "481175e17e155f19a3b31416530b6edf725e7034";
+    hash = "sha256-usBNOT/uzFdsKDe5Ik+C36zqL+BfT7Lp2rqKWrpQuqk=";
   };
 
   strictDeps = true;
