From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.qtconsole: enable __structuredAttrs
Date: Fri, 03 Jul 2026 22:53:56 +0000
Message-ID: <538261.patch.e2b1f4955f98@nixpkgs.nixlore.dev>
In-Reply-To: <538261@nixpkgs.nixlore.dev>
References: <538261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538261/commits/e2b1f4955f98acc3789ed1a5a70422035fbdc879
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtconsole/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/qtconsole/default.nix b/pkgs/development/python-modules/qtconsole/default.nix
index 0882f7c9a2b5..d144fa920206 100644
--- a/pkgs/development/python-modules/qtconsole/default.nix
+++ b/pkgs/development/python-modules/qtconsole/default.nix
@@ -23,6 +23,7 @@ buildPythonPackage (finalAttrs: {
   pname = "qtconsole";
   version = "5.7.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jupyter";
