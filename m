From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/59] mkslides: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:16 +0000
Message-ID: <584769.patch.ebdce35293f0@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/ebdce35293f0df3d5ba37ea5f9924da2fa57040b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkslides/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mk/mkslides/package.nix b/pkgs/by-name/mk/mkslides/package.nix
index 9b989275c9c5..9d5898039cfe 100644
--- a/pkgs/by-name/mk/mkslides/package.nix
+++ b/pkgs/by-name/mk/mkslides/package.nix
@@ -9,8 +9,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "2.0.23";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "MartenBE";
     repo = "mkslides";
