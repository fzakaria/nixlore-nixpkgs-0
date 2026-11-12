From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] slh-dsa: remove obsolete patch
Date: Thu, 12 Nov 2026 14:06:56 +0000
Message-ID: <587208.patch.d845dafe05a9@nixpkgs.nixlore.dev>
In-Reply-To: <587208@nixpkgs.nixlore.dev>
References: <587208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587208/commits/d845dafe05a9cbb5e8af0b58a096761e28e3d8a6
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/slh-dsa/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/slh-dsa/default.nix b/pkgs/development/python-modules/slh-dsa/default.nix
index 12b7e7b6ae11..12ba26508a2d 100644
--- a/pkgs/development/python-modules/slh-dsa/default.nix
+++ b/pkgs/development/python-modules/slh-dsa/default.nix
@@ -21,11 +21,6 @@ buildPythonPackage rec {
 
   env.SLHDSA_BUILD_OPTIMIZED = "1";
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"mypy>=1.10.1",' ""
-  '';
-
   build-system = [
     setuptools
     mypy
