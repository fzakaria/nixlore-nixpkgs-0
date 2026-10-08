From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] gradlew-fdroid: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:17 +0000
Message-ID: <571869.patch.ccdbcc0d87f9@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/ccdbcc0d87f9a947d35ba399d2689b3d78bc4cfe
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradlew-fdroid/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gr/gradlew-fdroid/package.nix b/pkgs/by-name/gr/gradlew-fdroid/package.nix
index 7318cdb15619..848431cf2fc9 100644
--- a/pkgs/by-name/gr/gradlew-fdroid/package.nix
+++ b/pkgs/by-name/gr/gradlew-fdroid/package.nix
@@ -9,7 +9,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gradlew-fdroid";
   version = "0-unstable-2026-06-06";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitLab {
     owner = "fdroid";
