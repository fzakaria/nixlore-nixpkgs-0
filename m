From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.sqlite-utils: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:27 +0000
Message-ID: <572961.patch.a3e99df8c923@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/a3e99df8c9238dc1d25dde45eb2930118847ef4e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlite-utils/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
index f3643be4223a..2835ce517113 100644
--- a/pkgs/development/python-modules/sqlite-utils/default.nix
+++ b/pkgs/development/python-modules/sqlite-utils/default.nix
@@ -19,7 +19,6 @@ buildPythonPackage (finalAttrs: {
   pname = "sqlite-utils";
   version = "4.2.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   build-system = [ setuptools ];
 
