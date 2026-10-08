From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] lufus: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:43 +0000
Message-ID: <571869.patch.92da598ec86d@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/92da598ec86d5f5e291575266846e4f9509b4fb3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lufus/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/lu/lufus/package.nix b/pkgs/by-name/lu/lufus/package.nix
index 5bb509796517..7352d9514f60 100644
--- a/pkgs/by-name/lu/lufus/package.nix
+++ b/pkgs/by-name/lu/lufus/package.nix
@@ -37,8 +37,6 @@ python313Packages.buildPythonApplication (finalAttrs: {
     copyDesktopItems
   ];
 
-  __structuredAttrs = true;
-
   postInstall = ''
     makeWrapper ${python313Packages.python.interpreter} $out/bin/lufus \
       --add-flags "-m lufus" \
