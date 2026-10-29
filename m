From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htmldoc: 1.9.24 -> 1.9.25
Date: Thu, 29 Oct 2026 00:45:32 +0000
Message-ID: <580319.patch.0aebbd21e526@nixpkgs.nixlore.dev>
In-Reply-To: <580319@nixpkgs.nixlore.dev>
References: <580319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580319/commits/0aebbd21e5269b7d347eb55c04701653ccc8822f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htmldoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/htmldoc/package.nix b/pkgs/by-name/ht/htmldoc/package.nix
index ef0f8e694705..b921063f2d5f 100644
--- a/pkgs/by-name/ht/htmldoc/package.nix
+++ b/pkgs/by-name/ht/htmldoc/package.nix
@@ -13,12 +13,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "htmldoc";
-  version = "1.9.24";
+  version = "1.9.25";
   src = fetchFromGitHub {
     owner = "michaelrsweet";
     repo = "htmldoc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pgJJunh/Tt5lJ2uueut/rlX5KZyadNR5PMTE0kZWHPM=";
+    hash = "sha256-6WV9vJuF2lYy66RbPJT4WaAy8j7H/OHPbg2w9cnLwo8=";
   };
 
   nativeBuildInputs = [ pkg-config ];
