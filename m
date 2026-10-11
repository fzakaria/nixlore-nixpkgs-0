From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.sqlalchemy-adapter: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:21 +0000
Message-ID: <572961.patch.231d90e4a66b@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/231d90e4a66bf64f323bf8e179ed0143c1a370f3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlalchemy-adapter/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sqlalchemy-adapter/default.nix b/pkgs/development/python-modules/sqlalchemy-adapter/default.nix
index 0a2cbe6f46ff..5e0a11d874fb 100644
--- a/pkgs/development/python-modules/sqlalchemy-adapter/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-adapter/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage (finalAttrs: {
   pname = "sqlalchemy-adapter";
   version = "1.9.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "officialpycasbin";
