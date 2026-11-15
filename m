From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enzyme: 0.0.304 -> 0.0.312
Date: Sun, 15 Nov 2026 19:39:24 +0000
Message-ID: <588714.patch.62384a047eb1@nixpkgs.nixlore.dev>
In-Reply-To: <588714@nixpkgs.nixlore.dev>
References: <588714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588714/commits/62384a047eb13cfdfe650c9545cc1cc33968fdba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enzyme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/enzyme/package.nix b/pkgs/by-name/en/enzyme/package.nix
index 4578c8a403a0..bcbf4aea543c 100644
--- a/pkgs/by-name/en/enzyme/package.nix
+++ b/pkgs/by-name/en/enzyme/package.nix
@@ -7,13 +7,13 @@
 }:
 llvmPackages.stdenv.mkDerivation rec {
   pname = "enzyme";
-  version = "0.0.304";
+  version = "0.0.312";
 
   src = fetchFromGitHub {
     owner = "EnzymeAD";
     repo = "Enzyme";
     rev = "v${version}";
-    hash = "sha256-S/sETvdt7ofLprkUD0uiGrKvhxLz/KG3g2XGy3ttOhk=";
+    hash = "sha256-RzwOKFhGCS9rd/cORwgHhFJfaXbRdr/TFhK6oOProvk=";
   };
 
   postPatch = ''
