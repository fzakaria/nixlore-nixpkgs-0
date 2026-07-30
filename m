From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmt: 6.6.0 -> 6.7.0
Date: Thu, 30 Jul 2026 01:30:36 +0000
Message-ID: <547271.patch.6ca21d078a01@nixpkgs.nixlore.dev>
In-Reply-To: <547271@nixpkgs.nixlore.dev>
References: <547271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547271/commits/6ca21d078a01bd05d5177af3036aa528b29d84eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gm/gmt/package.nix b/pkgs/by-name/gm/gmt/package.nix
index 547b97466567..cad1182aa964 100644
--- a/pkgs/by-name/gm/gmt/package.nix
+++ b/pkgs/by-name/gm/gmt/package.nix
@@ -18,13 +18,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "gmt";
-  version = "6.6.0";
+  version = "6.7.0";
 
   src = fetchFromGitHub {
     owner = "GenericMappingTools";
     repo = "gmt";
     tag = finalAttrs.version;
-    hash = "sha256-ODJwnjZjWpR5Dg0gNimtrOCCgseJ8INfKEBKP7/bYIc=";
+    hash = "sha256-uGPzMcE0bPJFqH+u9aOz5zhv/UYGnk4oyQ468msfIyE=";
   };
 
   nativeBuildInputs = [ cmake ];
