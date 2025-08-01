From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lasuite-docs: 3.4.2 -> 3.5.0
Date: Fri, 01 Aug 2025 10:41:21 +0000
Message-ID: <430080.patch.9613d25b1ab6@nixpkgs.nixlore.dev>
In-Reply-To: <430080@nixpkgs.nixlore.dev>
References: <430080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430080/commits/9613d25b1ab6ed5fc2e2641df928754bb817a60c
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/suitenumerique/docs/releases/tag/v3.5.0
https://github.com/suitenumerique/docs/compare/v3.4.2...v3.5.0
---
 pkgs/by-name/la/lasuite-docs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-docs/package.nix b/pkgs/by-name/la/lasuite-docs/package.nix
index f25376f6080e..5892db3dea8e 100644
--- a/pkgs/by-name/la/lasuite-docs/package.nix
+++ b/pkgs/by-name/la/lasuite-docs/package.nix
@@ -24,14 +24,14 @@ in
 
 python.pkgs.buildPythonApplication rec {
   pname = "lasuite-docs";
-  version = "3.4.2";
+  version = "3.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "docs";
     tag = "v${version}";
-    hash = "sha256-uo49y+tJXdc8gfFIHSIEk0DEowMsHWA64IxlHpFHUTU=";
+    hash = "sha256-GI6/YRJCu2FeR/pCCsdnZtzREQKyyfY4RVvE+0PpnN0=";
   };
 
   sourceRoot = "source/src/backend";
