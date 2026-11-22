From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mouseless: 0.2.0 -> 0.4.0
Date: Sun, 22 Nov 2026 21:07:11 +0000
Message-ID: <591851.patch.681b5fd78829@nixpkgs.nixlore.dev>
In-Reply-To: <591851@nixpkgs.nixlore.dev>
References: <591851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591851/commits/681b5fd7882928a556f08a9999ae3cb8b9b237e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mouseless/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mouseless/package.nix b/pkgs/by-name/mo/mouseless/package.nix
index 84e50ab78cc6..7d5cdaf111df 100644
--- a/pkgs/by-name/mo/mouseless/package.nix
+++ b/pkgs/by-name/mo/mouseless/package.nix
@@ -6,15 +6,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "mouseless";
-  version = "0.2.0";
+  version = "0.4.0";
 
-  vendorHash = "sha256-2q7L9BVcAaT4h/vUcNjVc5nOAFnb4J3WabcEGxI+hsA=";
+  vendorHash = "sha256-X5qNtvUMM5UFcH7zAryAU/WnBUpkNpY+KwA/Hy1U+OQ=";
 
   src = fetchFromGitHub {
     owner = "jbensmann";
     repo = "mouseless";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iDSTV2ugvHoBuQWmMg2ILXP/Mlt7eq5B2dVaB0jwJOE=";
+    hash = "sha256-iWGxtx76+Fwuo3+SJ/mklu/4nLG/rbgF7/jF+2zME2g=";
   };
 
   meta = {
