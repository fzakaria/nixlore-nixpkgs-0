From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] python3Packages.pytest-mysql: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:53:03 +0000
Message-ID: <564651.patch.836641535225@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/836641535225b67c45ea120643f3344f554ba951
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-mysql/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-mysql/default.nix b/pkgs/development/python-modules/pytest-mysql/default.nix
index 6c930ca96754..2e7ec4da3cac 100644
--- a/pkgs/development/python-modules/pytest-mysql/default.nix
+++ b/pkgs/development/python-modules/pytest-mysql/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage (finalAttrs: {
   pname = "pytest-mysql";
   version = "5.0.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dbfixtures";
