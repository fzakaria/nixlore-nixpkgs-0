From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] gz-math: 9.1.0 -> 9.3.0
Date: Tue, 31 Mar 2026 08:55:32 +0000
Message-ID: <505237.patch.98f650f01a13@nixpkgs.nixlore.dev>
In-Reply-To: <505237@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237/commits/98f650f01a13bd244fb876df8d916b5195da5c93
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
---
 pkgs/by-name/gz/gz-math/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
index 58eadd924ce8..aef7ad2ca316 100644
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
