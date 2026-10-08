From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] interactive-html-bom-inti-cmnb: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:25 +0000
Message-ID: <571869.patch.cd22d27abdbb@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/cd22d27abdbbff7621f4857722d429c0d68408f2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix b/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
index 96fcc2a244c4..18f3eb8b23da 100644
--- a/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
+++ b/pkgs/by-name/in/interactive-html-bom-inti-cmnb/package.nix
@@ -51,8 +51,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ln -s $out/bin/generate_interactive_bom $out/bin/generate_interactive_bom.py
   '';
 
-  __structuredAttrs = true;
-
   meta = {
     description = "Interactive HTML BOM generation for KiCad, EasyEDA, Eagle, Fusion360 and Allegro PCB designer";
     homepage = "https://github.com/INTI-CMNB/InteractiveHtmlBom";
