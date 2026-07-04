From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.gftools: remove outdated dependency to fix build
Date: Sat, 04 Jul 2026 07:18:38 +0000
Message-ID: <538318.patch.e0ac37b91594@nixpkgs.nixlore.dev>
In-Reply-To: <538318@nixpkgs.nixlore.dev>
References: <538318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538318/commits/e0ac37b915947389138a4d8a63398d69361f850a
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg_resources was removed from the source code.
It started causing dependency conflicts because python3Packages.fs
depends on setuptools 80.
---
 pkgs/development/python-modules/gftools/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index 8bbc95076833..72bbfd772b87 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -158,7 +158,6 @@ buildPythonPackage rec {
     requests
     rich
     ruamel-yaml
-    setuptools
     skia-pathops
     statmake
     strictyaml
