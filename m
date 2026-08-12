From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] croncpp: 2023.03.30 -> 2026.08.12
Date: Wed, 12 Aug 2026 15:16:52 +0000
Message-ID: <551920.patch.6432c6358d94@nixpkgs.nixlore.dev>
In-Reply-To: <551920@nixpkgs.nixlore.dev>
References: <551920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551920/commits/6432c6358d9441749c0567098be32236b4a4773a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/croncpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/croncpp/package.nix b/pkgs/by-name/cr/croncpp/package.nix
index 5f41addad414..981e8edc6601 100644
--- a/pkgs/by-name/cr/croncpp/package.nix
+++ b/pkgs/by-name/cr/croncpp/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "croncpp";
-  version = "2023.03.30";
+  version = "2026.08.12";
 
   src = fetchFromGitHub {
     owner = "mariusbancila";
     repo = "croncpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SBjNzy54OGEMemBp+c1gaH90Dc7ySL915z4E64cBWTI=";
+    hash = "sha256-qdl9494mpmozt6Rmd20MUeGeILWmNGHaxDgW2JnlUvs=";
   };
 
   nativeBuildInputs = [ cmake ];
