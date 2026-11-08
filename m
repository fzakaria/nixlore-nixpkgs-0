From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/59] radian: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:19 +0000
Message-ID: <584769.patch.d473b5b6eaac@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/d473b5b6eaac30df31ce6fc8626e94eaa73d8f36
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radian/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ra/radian/package.nix b/pkgs/by-name/ra/radian/package.nix
index 5f3e8649fb2d..4059e62bab56 100644
--- a/pkgs/by-name/ra/radian/package.nix
+++ b/pkgs/by-name/ra/radian/package.nix
@@ -13,8 +13,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "0.7.1";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "randy3k";
     repo = "radian";
