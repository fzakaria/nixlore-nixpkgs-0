From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/59] python3Packages.mkdocs-simple-blog: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:42 +0000
Message-ID: <584769.patch.86169dbfcdf9@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/86169dbfcdf9f98d56e9e23b3d6924fd5393d29e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-simple-blog/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
index 4ab213a5dc98..c729b9335a98 100644
--- a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
+++ b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.4.3";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "FernandoCelmer";
     repo = "mkdocs-simple-blog";
