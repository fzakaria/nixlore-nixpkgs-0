From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.vfblib: 0.12.2 -> 0.12.3
Date: Thu, 26 Nov 2026 17:57:56 +0000
Message-ID: <593744.patch.92b5ea863894@nixpkgs.nixlore.dev>
In-Reply-To: <593744@nixpkgs.nixlore.dev>
References: <593744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593744/commits/92b5ea86389475159d1bbe4de518f0e365923575
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vfblib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/vfblib/default.nix b/pkgs/development/python-modules/vfblib/default.nix
index 046ee25a96a0..4d45cbf82b63 100644
--- a/pkgs/development/python-modules/vfblib/default.nix
+++ b/pkgs/development/python-modules/vfblib/default.nix
@@ -15,19 +15,19 @@
 
 buildPythonPackage rec {
   pname = "vfblib";
-  version = "0.12.2";
+  version = "0.12.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LucasFonts";
     repo = "vfbLib";
     tag = "v${version}";
-    hash = "sha256-QjGER9jlNc6sbbWGDrJ5Xa2qZLQgV9Pa3ENnOd4snuc=";
+    hash = "sha256-/jPck5hfEXOcYWsatmoQYHBKQLSH4Efw3NMOQuv9ppw=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.12.23,<0.13" "uv_build"
+      --replace-fail "uv_build>=0.13.7,<0.14" "uv_build"
   '';
 
   build-system = [
