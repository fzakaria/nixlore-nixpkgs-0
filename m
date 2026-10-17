From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/49] python3Packages.harlequin-odbc: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:26 +0000
Message-ID: <575230.patch.cca8e3685c20@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/cca8e3685c208df1d16369ea50496f12cfc2a598
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/harlequin-odbc/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/harlequin-odbc/default.nix b/pkgs/development/python-modules/harlequin-odbc/default.nix
index dbaa4a720fc1..4cbbc77e4bcc 100644
--- a/pkgs/development/python-modules/harlequin-odbc/default.nix
+++ b/pkgs/development/python-modules/harlequin-odbc/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage (finalAttrs: {
   pname = "harlequin-odbc";
   version = "0.4.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tconbeer";
