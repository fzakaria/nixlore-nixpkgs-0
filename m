From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xenia-canary: 0-unstable-2026-07-19 -> 0-unstable-2026-07-27
Date: Wed, 29 Jul 2026 04:32:53 +0000
Message-ID: <546958.patch.58e5d9885cd1@nixpkgs.nixlore.dev>
In-Reply-To: <546958@nixpkgs.nixlore.dev>
References: <546958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546958/commits/58e5d9885cd1edb646b321aee5a9e80d3653eaf7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenia-canary/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index 0dfaa51b59aa..145c4ef57ce9 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -33,14 +33,14 @@ let
 in
 llvmPackages_20.stdenv.mkDerivation {
   pname = "xenia-canary";
-  version = "0-unstable-2026-07-19";
+  version = "0-unstable-2026-07-27";
 
   src = fetchFromGitHub {
     owner = "xenia-canary";
     repo = "xenia-canary";
     fetchSubmodules = true;
-    rev = "a635ac64f5ca37c0b789e8b4166b53dc673b213f";
-    hash = "sha256-CJtmXMLNtfESjhm+6p2s1srw39Z1iQ+OUBrJQzf//0Y=";
+    rev = "888b9ad2588f432f2ab87c293f371ae6ca20ea2b";
+    hash = "sha256-C6ISksjgI1+U/CKWLr+LED7IrkXwcyHZgSbMU9gsrVE=";
   };
 
   dontConfigure = true;
