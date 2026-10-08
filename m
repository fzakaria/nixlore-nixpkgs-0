From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] catgirldownloader: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:42 +0000
Message-ID: <571869.patch.328113eaf749@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/328113eaf7499577714e4fb315ac53479edeb21e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catgirldownloader/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ca/catgirldownloader/package.nix b/pkgs/by-name/ca/catgirldownloader/package.nix
index 9c9a542d9c5e..dee8faeabde2 100644
--- a/pkgs/by-name/ca/catgirldownloader/package.nix
+++ b/pkgs/by-name/ca/catgirldownloader/package.nix
@@ -16,7 +16,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "catgirldownloader";
   version = "0.5";
 
-  __structuredAttrs = true;
   pyproject = false;
 
   src = fetchFromGitHub {
