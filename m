From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-curl: 0.10 -> 1.0.0
Date: Tue, 24 Nov 2026 00:15:00 +0000
Message-ID: <592339.patch.bc19017f020b@nixpkgs.nixlore.dev>
In-Reply-To: <592339@nixpkgs.nixlore.dev>
References: <592339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592339/commits/bc19017f020b39d5e295635ae3eaae127749346c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-curl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-curl/package.nix b/pkgs/by-name/gu/guile-curl/package.nix
index 4276a9969c67..a085d8c56061 100644
--- a/pkgs/by-name/gu/guile-curl/package.nix
+++ b/pkgs/by-name/gu/guile-curl/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-curl";
-  version = "0.10";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "spk121";
     repo = "guile-curl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pCYihn3Z0AeGt/6HueMAz0kPFYLVSB5NDPPGOUaAI2U=";
+    hash = "sha256-KbeSrRf9H5XjOLUMoUjgSwqhqlfp2tj64hYKNBNQb6w=";
   };
 
   strictDeps = true;
