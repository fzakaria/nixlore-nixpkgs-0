From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] inventree-part-import: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:26 +0000
Message-ID: <571869.patch.7fe3149d2f7d@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/7fe3149d2f7dfcd53a2d24ddd46c0cb9647acfe5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inventree-part-import/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/in/inventree-part-import/package.nix b/pkgs/by-name/in/inventree-part-import/package.nix
index d673e1d2bb95..b91b5c7fe2f5 100644
--- a/pkgs/by-name/in/inventree-part-import/package.nix
+++ b/pkgs/by-name/in/inventree-part-import/package.nix
@@ -11,7 +11,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "inventree-part-import";
   version = "1.9.2";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "30350n";
