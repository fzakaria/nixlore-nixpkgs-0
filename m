From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seconlay: 0-unstable-2026-11-14 -> 0-unstable-2026-12-09
Date: Wed, 09 Dec 2026 19:39:49 +0000
Message-ID: <599995.patch.70208dfce4e5@nixpkgs.nixlore.dev>
In-Reply-To: <599995@nixpkgs.nixlore.dev>
References: <599995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599995/commits/70208dfce4e5b488be31878937c7f2ae5ec3d16f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seconlay/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seconlay/package.nix b/pkgs/by-name/se/seconlay/package.nix
index 38d9201a2585..efbd5c8e9739 100644
--- a/pkgs/by-name/se/seconlay/package.nix
+++ b/pkgs/by-name/se/seconlay/package.nix
@@ -12,14 +12,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "seconlay";
-  version = "0-unstable-2026-11-14";
+  version = "0-unstable-2026-12-09";
 
   src = fetchFromGitLab {
     group = "alasca.cloud";
     owner = "scl";
     repo = "scl-management";
-    rev = "b28c06cfeaad0ca8477b3104c851fd395a890103";
-    hash = "sha256-apkl8cAQtUI/iQi/N1ZRHP4T4UG9ZMurhVYaoZNgRjE=";
+    rev = "3875c791cd2c7c583b2d563fae7629008f03a010";
+    hash = "sha256-NoaXuI+3rV0y8Sr16JaXs3Ug6gCrP+jX8wlKbeqbGU4=";
   };
 
   cargoHash = "sha256-njFKZScbr+owYMsqvDwdDnwd4hzxHcPqPoElF0U1u7c=";
