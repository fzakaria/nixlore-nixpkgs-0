From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-docs: 3.4.2 -> 3.5.0
Date: Mon, 01 Sep 2025 08:22:46 +0000
Message-ID: <439110.patch.50846f59dfdc@nixpkgs.nixlore.dev>
In-Reply-To: <439110@nixpkgs.nixlore.dev>
References: <439110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439110/commits/50846f59dfdc194d95d825097f8d38e1cfe54827
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/suitenumerique/docs/compare/v3.4.2...v3.5.0

Changelog: https://github.com/suitenumerique/docs/blob/v3.5.0/CHANGELOG.md
---
 pkgs/by-name/la/lasuite-docs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index 322f61ae8e95..fd0844c4865e 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -26,12 +26,12 @@ let
     };
   };
 
-  version = "3.4.2";
+  version = "3.5.0";
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${version}";
-    hash = "sha256-uo49y+tJXdc8gfFIHSIEk0DEowMsHWA64IxlHpFHUTU=";
+    hash = "sha256-GI6/YRJCu2FeR/pCCsdnZtzREQKyyfY4RVvE+0PpnN0=";
   };
 
   mail-templates = stdenv.mkDerivation {
