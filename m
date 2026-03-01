From: "rdk31" <rdk31@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyicloud: remove pyproject patch
Date: Sun, 01 Mar 2026 17:10:09 +0000
Message-ID: <495555.patch.ccd4f69e6092@nixpkgs.nixlore.dev>
In-Reply-To: <495555@nixpkgs.nixlore.dev>
References: <495555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495555/commits/ccd4f69e609230c8b07d323a2ec362ab9912b182
X-GitHub-Login: rdk31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyicloud/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyicloud/default.nix b/pkgs/development/python-modules/pyicloud/default.nix
index c5d8c4607d27..b5ab00d1a7aa 100644
--- a/pkgs/development/python-modules/pyicloud/default.nix
+++ b/pkgs/development/python-modules/pyicloud/default.nix
@@ -30,11 +30,6 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-6Z5YhEqRzThQM5nHG0o+q4Rm/+A/ss3N6RDRz6mPJm4=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools >= 77.0,< 80.10" setuptools
-  '';
-
   build-system = [
     setuptools
     setuptools-scm
