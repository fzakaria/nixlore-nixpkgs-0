From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] adpathfinder: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:22 +0000
Message-ID: <571869.patch.527350d5977d@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/527350d5977d9aca52f2e91566ff7516df2c5ef7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adpathfinder/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ad/adpathfinder/package.nix b/pkgs/by-name/ad/adpathfinder/package.nix
index 223fcfafc5b6..97f6d093b074 100644
--- a/pkgs/by-name/ad/adpathfinder/package.nix
+++ b/pkgs/by-name/ad/adpathfinder/package.nix
@@ -10,8 +10,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "1.2.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "NetSPI";
     repo = "AD-PathFinder";
