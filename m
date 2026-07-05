From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyiceberg: enable __structuredAttrs
Date: Sun, 05 Jul 2026 19:39:59 +0000
Message-ID: <538762.patch.01bfb6dcb3e6@nixpkgs.nixlore.dev>
In-Reply-To: <538762@nixpkgs.nixlore.dev>
References: <538762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538762/commits/01bfb6dcb3e607144b510b4681956c2bbe904524
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyiceberg/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix
index 34b6b14ef07d..da85a22cde01 100644
--- a/pkgs/development/python-modules/pyiceberg/default.nix
+++ b/pkgs/development/python-modules/pyiceberg/default.nix
@@ -62,6 +62,7 @@ buildPythonPackage (finalAttrs: {
   pname = "pyiceberg";
   version = "0.11.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "apache";
