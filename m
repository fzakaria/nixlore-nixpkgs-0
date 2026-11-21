From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gz-math: 9.1.0 -> 9.3.0
Date: Sat, 21 Nov 2026 21:29:06 +0000
Message-ID: <591483.patch.cd58bff3aa45@nixpkgs.nixlore.dev>
In-Reply-To: <591483@nixpkgs.nixlore.dev>
References: <591483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591483/commits/cd58bff3aa4537bbe028ecdd156a880a16b7b446
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-math/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
index 442bbd8bb98b..2730ba094a55 100644
--- a/pkgs/by-name/gz/gz-math/package.nix
+++ b/pkgs/by-name/gz/gz-math/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gz-math";
-  version = "9.1.0";
+  version = "9.3.0";
 
   src = fetchFromGitHub {
     owner = "gazebosim";
     repo = "gz-math";
     tag = "gz-math${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
-    hash = "sha256-Kc9g5D52+NVygYLpMf+4GFPPn2sTEfXBOC14iw39NlA=";
+    hash = "sha256-K5K/KISfKLZrEXqD4sdjJJ+6itgrVH5llonatTq9prw=";
   };
 
   strictDeps = true;
