From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] nirimod: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:56 +0000
Message-ID: <571869.patch.d0dd4b35d4e6@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/d0dd4b35d4e648cee2cad9d6a1ece4d88e69e558
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nirimod/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ni/nirimod/package.nix b/pkgs/by-name/ni/nirimod/package.nix
index 333c8660bf8a..3f408f3d186d 100644
--- a/pkgs/by-name/ni/nirimod/package.nix
+++ b/pkgs/by-name/ni/nirimod/package.nix
@@ -16,8 +16,6 @@ python3Packages.buildPythonApplication {
   version = "0-unstable-2026-09-19";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "srinivasr";
     repo = "nirimod";
