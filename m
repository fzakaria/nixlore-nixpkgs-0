From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] mobsf: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:50 +0000
Message-ID: <571869.patch.c0fb62057e74@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/c0fb62057e7418b1cb678eb1d1d82f7ee0d0c113
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mobsf/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mo/mobsf/package.nix b/pkgs/by-name/mo/mobsf/package.nix
index 9a3c1476fc26..a0d892a33fb5 100644
--- a/pkgs/by-name/mo/mobsf/package.nix
+++ b/pkgs/by-name/mo/mobsf/package.nix
@@ -56,7 +56,6 @@ buildPythonApplication (finalAttrs: {
   pname = "mobsf";
   version = "4.5.3";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "MobSF";
