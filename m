From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] gitfourchette: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:13 +0000
Message-ID: <571869.patch.1de29f38e612@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/1de29f38e6125da8fba111fc4d22b7a051c6a7e9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitfourchette/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
index 829167668e3d..1dff0eaa5086 100644
--- a/pkgs/by-name/gi/gitfourchette/package.nix
+++ b/pkgs/by-name/gi/gitfourchette/package.nix
@@ -17,7 +17,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gitfourchette";
   version = "1.11.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jorio";
