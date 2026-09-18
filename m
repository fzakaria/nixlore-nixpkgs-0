From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] python3Packages.wtforms-htmx: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:53:07 +0000
Message-ID: <564651.patch.d4e83f9316f6@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/d4e83f9316f6f47586ae86bb2c7225136f9bbc41
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wtforms-htmx/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/wtforms-htmx/default.nix b/pkgs/development/python-modules/wtforms-htmx/default.nix
index bda89c539d6a..cc6408b0fdf0 100644
--- a/pkgs/development/python-modules/wtforms-htmx/default.nix
+++ b/pkgs/development/python-modules/wtforms-htmx/default.nix
@@ -17,7 +17,6 @@ buildPythonPackage (finalAttrs: {
   pname = "wtforms-htmx";
   version = "0.1.3";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "yaal-coop";
