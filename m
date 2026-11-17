From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.setupmeta: drop pep440 dependency
Date: Tue, 17 Nov 2026 09:42:34 +0000
Message-ID: <589427.patch.90f57959a5a6@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/90f57959a5a6890063027dadf0cafe0b3633c0ac
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setupmeta/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/setupmeta/default.nix b/pkgs/development/python-modules/setupmeta/default.nix
index 0ee0c82f8a6d..fb9ac4c182db 100644
--- a/pkgs/development/python-modules/setupmeta/default.nix
+++ b/pkgs/development/python-modules/setupmeta/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   git,
   mock,
-  pep440,
   pip,
   pytestCheckHook,
   setuptools,
@@ -37,7 +36,6 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     git
     mock
-    pep440
     pip
     pytestCheckHook
     six
