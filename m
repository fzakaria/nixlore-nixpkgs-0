From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] hexora: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:21 +0000
Message-ID: <571869.patch.574b44378e7a@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/574b44378e7a5b18982f2158ef2d078efc5d943c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexora/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/he/hexora/package.nix b/pkgs/by-name/he/hexora/package.nix
index e4ad7d16238c..9c379ca15f77 100644
--- a/pkgs/by-name/he/hexora/package.nix
+++ b/pkgs/by-name/he/hexora/package.nix
@@ -14,7 +14,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "hexora";
   version = "0.3.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rushter";
