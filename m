From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goss: 0.4.9 -> 0.4.10
Date: Fri, 31 Jul 2026 06:28:15 +0000
Message-ID: <547648.patch.23f3cee192ae@nixpkgs.nixlore.dev>
In-Reply-To: <547648@nixpkgs.nixlore.dev>
References: <547648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547648/commits/23f3cee192aedcffe35e3513df0191f5e0f97108
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goss/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goss/package.nix b/pkgs/by-name/go/goss/package.nix
index 5264b17d8603..5f4cbd5496b0 100644
--- a/pkgs/by-name/go/goss/package.nix
+++ b/pkgs/by-name/go/goss/package.nix
@@ -15,16 +15,16 @@
 
 buildGoModule rec {
   pname = "goss";
-  version = "0.4.9";
+  version = "0.4.10";
 
   src = fetchFromGitHub {
     owner = "goss-org";
     repo = "goss";
     tag = "v${version}";
-    hash = "sha256-GdkLasokpWegjK4kZzAskp1NGwcuMjrjjau75cEo8kg=";
+    hash = "sha256-4DCPPeTL2x6mMpcP/cdyQWpqehGWkk7MWM7P93WzwCA=";
   };
 
-  vendorHash = "sha256-Rf6Xt54y1BN2o90rDW0WvEm4H5pPfsZ786MXFjsAFaM=";
+  vendorHash = "sha256-NlOS5APp9R45QpYKwP673pmN7CR+Ufz8LxWyMkrVeq0=";
 
   env.CGO_ENABLED = 0;
 
