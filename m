From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] python3Packages.flask-wtforms-htmx: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:53:00 +0000
Message-ID: <564651.patch.31bc82961521@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/31bc82961521abd816471466c7061c7d95cf3d6f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-wtforms-htmx/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-wtforms-htmx/default.nix b/pkgs/development/python-modules/flask-wtforms-htmx/default.nix
index ad58e10d6ddf..0fbf70a646ea 100644
--- a/pkgs/development/python-modules/flask-wtforms-htmx/default.nix
+++ b/pkgs/development/python-modules/flask-wtforms-htmx/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage (finalAttrs: {
   pname = "flask-wtforms-htmx";
   version = "0.1.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "yaal-coop";
