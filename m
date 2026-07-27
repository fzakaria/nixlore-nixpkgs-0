From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/48] python3Packages.setuptools_80: enable structuredAttrs
Date: Mon, 27 Jul 2026 10:42:36 +0000
Message-ID: <546248.patch.d7ff30b6f3e9@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/d7ff30b6f3e9927308a901be6f090a7bbecbc77e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools/80.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/setuptools/80.nix b/pkgs/development/python-modules/setuptools/80.nix
index db2a7edf0756..5d20bf68b5b8 100644
--- a/pkgs/development/python-modules/setuptools/80.nix
+++ b/pkgs/development/python-modules/setuptools/80.nix
@@ -43,6 +43,8 @@ buildPythonPackage (finalAttrs: {
     inherit distutils_80;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Utilities to facilitate the installation of Python packages";
     homepage = "https://github.com/pypa/setuptools";
